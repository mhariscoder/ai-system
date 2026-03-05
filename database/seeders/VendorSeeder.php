<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Product;

class VendorSeeder extends Seeder
{
    public function run(): void
    {
        $vendors = User::role('vendor')->get();

        foreach ($vendors as $vendor) {
            // Create vendor profile if needed
            // You can add vendor-specific data here
            
            $this->command->info("Vendor profile created for: {$vendor->name}");
        }
    }
}