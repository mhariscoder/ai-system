<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class RoleMiddleware
{
    public function handle(Request $request, Closure $next, $role)
    {
        if (!$request->user() || !$request->user()->hasRole($role)) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized. ' . $role . ' role required.'
            ], 403);
        }

        return $next($request);
    }
}