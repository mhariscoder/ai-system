<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\SupportTicket;
use App\Models\TicketMessage;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class SupportTicketController extends Controller
{
    /**
     * Get user's tickets
     */
    public function index(Request $request)
    {
        $user = $request->user();
        
        $tickets = SupportTicket::where('user_id', $user->id)
            ->orderBy('created_at', 'desc')
            ->paginate($request->get('per_page', 15));

        return $this->successResponse($tickets);
    }

    /**
     * Get all tickets (Admin only)
     */
    public function adminIndex(Request $request)
    {
        $this->authorize('view all tickets');

        $query = SupportTicket::with('user');

        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        if ($request->has('priority')) {
            $query->where('priority', $request->priority);
        }

        $tickets = $query->orderBy('created_at', 'desc')
            ->paginate($request->get('per_page', 15));

        return $this->successResponse($tickets);
    }

    /**
     * Create ticket
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'subject' => 'required|string|max:255',
            'description' => 'required|string',
            'category' => 'required|string',
            'order_id' => 'nullable|exists:orders,id',
            'priority' => 'sometimes|in:low,medium,high,urgent',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $ticket = SupportTicket::create([
            'ticket_number' => 'TKT-' . strtoupper(Str::random(8)),
            'user_id' => $request->user()->id,
            'order_id' => $request->order_id,
            'subject' => $request->subject,
            'description' => $request->description,
            'category' => $request->category,
            'priority' => $request->priority ?? SupportTicket::PRIORITY_MEDIUM,
            'status' => SupportTicket::STATUS_OPEN,
        ]);

        return $this->successResponse($ticket, 'Ticket created successfully', 201);
    }

    /**
     * Get single ticket
     */
    public function show(Request $request, $id)
    {
        $ticket = SupportTicket::with(['messages.user', 'order'])
            ->findOrFail($id);

        // Check authorization
        $user = $request->user();
        if ($user->hasRole('user') && $ticket->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        return $this->successResponse($ticket);
    }

    /**
     * Add message to ticket
     */
    public function addMessage(Request $request, $id)
    {
        $ticket = SupportTicket::findOrFail($id);
        $user = $request->user();

        // Check authorization
        if ($user->hasRole('user') && $ticket->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        $validator = Validator::make($request->all(), [
            'message' => 'required|string',
            'attachments' => 'sometimes|array',
            'attachments.*' => 'file|mimes:jpeg,png,jpg,pdf|max:5120',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $message = TicketMessage::create([
            'ticket_id' => $ticket->id,
            'user_id' => $user->id,
            'message' => $request->message,
            'is_staff' => $user->hasRole('admin') || $user->hasRole('vendor'),
        ]);

        // Update ticket status if it was closed
        if ($ticket->status === SupportTicket::STATUS_CLOSED) {
            $ticket->status = SupportTicket::STATUS_OPEN;
            $ticket->save();
        }

        // Handle attachments
        if ($request->hasFile('attachments')) {
            $attachments = [];
            foreach ($request->file('attachments') as $file) {
                $path = $file->store('ticket-attachments', 'public');
                $attachments[] = [
                    'name' => $file->getClientOriginalName(),
                    'path' => $path,
                    'size' => $file->getSize(),
                ];
            }
            $message->attachments = $attachments;
            $message->save();
        }

        return $this->successResponse($message, 'Message added successfully');
    }

    /**
     * Update ticket status (Admin/Vendor)
     */
    public function updateStatus(Request $request, $id)
    {
        $this->authorize('update ticket status');

        $ticket = SupportTicket::findOrFail($id);

        $validator = Validator::make($request->all(), [
            'status' => 'required|in:open,in_progress,resolved,closed',
            'comment' => 'sometimes|string',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $ticket->status = $request->status;

        if ($request->status === SupportTicket::STATUS_RESOLVED) {
            $ticket->resolved_at = now();
        } elseif ($request->status === SupportTicket::STATUS_CLOSED) {
            $ticket->closed_at = now();
        }

        $ticket->save();

        // Add system message about status change
        if ($request->has('comment')) {
            TicketMessage::create([
                'ticket_id' => $ticket->id,
                'user_id' => $request->user()->id,
                'message' => "Status changed to {$request->status}. Comment: {$request->comment}",
                'is_staff' => true,
            ]);
        }

        return $this->successResponse($ticket, 'Ticket status updated successfully');
    }

    /**
     * Assign ticket (Admin only)
     */
    public function assign(Request $request, $id)
    {
        $this->authorize('assign tickets');

        $ticket = SupportTicket::findOrFail($id);

        $validator = Validator::make($request->all(), [
            'assigned_to' => 'required|exists:users,id',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $ticket->assigned_to = $request->assigned_to;
        $ticket->save();

        TicketMessage::create([
            'ticket_id' => $ticket->id,
            'user_id' => $request->user()->id,
            'message' => "Ticket assigned to user ID: {$request->assigned_to}",
            'is_staff' => true,
        ]);

        return $this->successResponse($ticket, 'Ticket assigned successfully');
    }
}