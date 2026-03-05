<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\SupportTicket;
use App\Models\TicketMessage;
use App\Models\Order;
use Illuminate\Support\Str;

class SupportTicketSeeder extends Seeder
{
    public function run(): void
    {
        $customers = User::role('user')->get();
        $admins = User::role('admin')->get();
        $orders = Order::all();

        $categories = [
            'Order Issue',
            'Product Question',
            'Payment Problem',
            'Shipping Delay',
            'Return Request',
            'Technical Support',
            'Account Issue',
            'General Inquiry',
        ];

        $priorities = [
            SupportTicket::PRIORITY_LOW,
            SupportTicket::PRIORITY_MEDIUM,
            SupportTicket::PRIORITY_HIGH,
            SupportTicket::PRIORITY_URGENT,
        ];

        $statuses = [
            SupportTicket::STATUS_OPEN,
            SupportTicket::STATUS_IN_PROGRESS,
            SupportTicket::STATUS_RESOLVED,
            SupportTicket::STATUS_CLOSED,
        ];

        $subjects = [
            'Order not delivered',
            'Wrong item received',
            'Product quality issue',
            'Payment not processed',
            'Shipping address change',
            'Refund request',
            'Product compatibility question',
            'Account login issue',
            'Discount code not working',
            'Missing parts in shipment',
        ];

        $descriptions = [
            'I ordered this product 2 weeks ago but still haven\'t received it. Can you please check the status?',
            'The item I received is different from what I ordered. I need to return it.',
            'The product arrived damaged. Can you arrange a replacement?',
            'My payment was charged but the order shows as pending. Please help.',
            'I need to change my shipping address before the order is dispatched.',
            'I would like to request a refund for this order.',
            'Is this product compatible with [specific model]?',
            'I cannot log into my account. It says password is incorrect.',
            'The discount code I tried to use says expired but it should still be valid.',
            'Some parts are missing from my shipment. Can you send the missing items?',
        ];

        foreach ($customers as $customer) {
            // Create 1-3 tickets per customer
            $ticketCount = rand(1, 3);

            for ($i = 0; $i < $ticketCount; $i++) {
                $order = $orders->random();
                $priority = $priorities[array_rand($priorities)];
                $status = $statuses[array_rand($statuses)];
                $subjectIndex = array_rand($subjects);

                $ticket = SupportTicket::create([
                    'ticket_number' => 'TKT-' . strtoupper(Str::random(8)),
                    'user_id' => $customer->id,
                    'order_id' => rand(0, 1) ? $order->id : null,
                    'subject' => $subjects[$subjectIndex],
                    'description' => $descriptions[$subjectIndex],
                    'category' => $categories[array_rand($categories)],
                    'priority' => $priority,
                    'status' => $status,
                    'assigned_to' => ($status !== SupportTicket::STATUS_OPEN) ? $admins->random()->id : null,
                    'resolved_at' => ($status === SupportTicket::STATUS_RESOLVED) ? now()->subDays(rand(1, 5)) : null,
                    'closed_at' => ($status === SupportTicket::STATUS_CLOSED) ? now()->subDays(rand(1, 10)) : null,
                    'created_at' => now()->subDays(rand(1, 30)),
                ]);

                // Add initial message
                TicketMessage::create([
                    'ticket_id' => $ticket->id,
                    'user_id' => $customer->id,
                    'message' => $ticket->description,
                    'is_staff' => false,
                    'created_at' => $ticket->created_at,
                ]);

                // Add some responses if ticket is not open
                if ($ticket->status !== SupportTicket::STATUS_OPEN) {
                    // Staff response
                    TicketMessage::create([
                        'ticket_id' => $ticket->id,
                        'user_id' => $ticket->assigned_to,
                        'message' => $this->getStaffResponse($ticket->subject),
                        'is_staff' => true,
                        'created_at' => $ticket->created_at->addHours(rand(1, 24)),
                    ]);

                    // Customer reply sometimes
                    if (rand(0, 1)) {
                        TicketMessage::create([
                            'ticket_id' => $ticket->id,
                            'user_id' => $customer->id,
                            'message' => 'Thank you for your help!',
                            'is_staff' => false,
                            'created_at' => $ticket->created_at->addHours(rand(25, 48)),
                        ]);
                    }
                }

                $this->command->info("Ticket created: {$ticket->ticket_number}");
            }
        }
    }

    private function getStaffResponse($subject): string
    {
        $responses = [
            'We apologize for the delay. Your order is being processed and will ship soon.',
            'I understand your concern. Let me help you with the return process.',
            'I have checked your order and will process the refund immediately.',
            'Thank you for reporting this issue. We have updated your shipping address.',
            'I have looked into this and found that the discount code is valid. Please try again.',
            'We are sending the missing parts today. You should receive them in 3-5 business days.',
            'The product is compatible. I can confirm this for you.',
            'I have reset your password. Please check your email for the new temporary password.',
        ];

        return $responses[array_rand($responses)];
    }
}