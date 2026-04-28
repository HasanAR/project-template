# Malaysian Development Patterns

## Billplz Payment

```php
$response = Http::withBasicAuth($apiKey, '')
    ->post('https://www.billplz.com/api/v3/bills', [
        'collection_id' => $collectionId,
        'email' => $email,
        'mobile' => '+60123456789', // Include country code
        'amount' => $amount * 100,  // In cents!
        'callback_url' => $callbackUrl,
    ]);
```

**Gotchas:**
- `paid` is STRING 'true'/'false', not boolean
- Amount in CENTS (multiply by 100)
- Phone must have +60 prefix

## Phone Format

```php
function formatMalaysianPhone($phone) {
    $phone = preg_replace('/\D/', '', $phone);
    if (str_starts_with($phone, '60')) $phone = substr($phone, 2);
    if (str_starts_with($phone, '0')) $phone = substr($phone, 1);
    return '+60' . $phone;
}
```

## WhatsApp (wa.me)

```php
$phone = '60123456789'; // No + for wa.me
$url = "https://wa.me/{$phone}?text=" . urlencode($message);
```

## PDPA Compliance

- Get explicit consent before collecting data
- Privacy policy checkbox (required)
- Allow users to access/delete their data
