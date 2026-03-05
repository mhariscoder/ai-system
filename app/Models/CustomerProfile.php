<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CustomerProfile extends Model
{
    protected $table = 'customer_profiles';

    protected $fillable = [
        'user_id',
        'phone',
        'birth_date',
        'gender',
        'country',
        'city',
        'address',
        'postal_code',
        'timezone',
        'language',
        'avatar',
        'loyalty_tier',
        'loyalty_points',
        'acquisition_channel',
        'acquisition_campaign',
        'referral_code',
        'referred_by',
    ];

    protected $casts = [
        'birth_date' => 'date',
        'loyalty_points' => 'integer',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function referredBy()
    {
        return $this->belongsTo(User::class, 'referred_by');
    }

    public function referrals()
    {
        return $this->hasMany(CustomerProfile::class, 'referred_by', 'user_id');
    }
}