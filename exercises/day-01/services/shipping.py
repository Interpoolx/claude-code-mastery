import random
import datetime

CARRIERS = ["fedex", "ups", "dhl", "usps"]

RATES = {
    ("US", "standard"): 5.99,
    ("US", "express"): 14.99,
    ("US", "overnight"): 29.99,
    ("UK", "standard"): 12.99,
    ("UK", "express"): 24.99,
    ("DE", "standard"): 11.99,
    ("DE", "express"): 22.99,
    ("IN", "standard"): 8.99,
    ("IN", "express"): 18.99,
}

TRANSIT_DAYS = {
    "standard": 5,
    "express": 2,
    "overnight": 1,
}

def quote(country, method):
    key = (country, method)
    if key not in RATES:
        raise ValueError(f"no rate for {country}/{method}")
    return RATES[key]

def book(order_id, country, method, weight_kg):
    if weight_kg <= 0:
        raise ValueError("weight must be positive")
    base = quote(country, method)
    surcharge = 0
    if weight_kg > 5:
        surcharge = round((weight_kg - 5) * 1.5, 2)
    carrier = random.choice(CARRIERS)
    tracking = f"{carrier.upper()}-{random.randint(100000000, 999999999)}"
    ship_date = datetime.date.today()
    eta = ship_date + datetime.timedelta(days=TRANSIT_DAYS[method])
    return {
        "order_id": order_id,
        "carrier": carrier,
        "tracking": tracking,
        "method": method,
        "cost": round(base + surcharge, 2),
        "ship_date": str(ship_date),
        "eta": str(eta),
        "status": "booked"
    }

def track(tracking_number):
    carrier = tracking_number.split("-")[0].lower()
    if carrier not in CARRIERS:
        raise ValueError(f"unknown carrier in tracking number: {tracking_number}")
    statuses = ["booked", "picked_up", "in_transit", "out_for_delivery", "delivered"]
    current = random.choice(statuses)
    return {"tracking": tracking_number, "carrier": carrier, "status": current}

def cancel(tracking_number):
    status = track(tracking_number)["status"]
    if status in ("out_for_delivery", "delivered"):
        raise RuntimeError(f"cannot cancel shipment with status: {status}")
    return {"tracking": tracking_number, "cancelled": True}

def bulk_quote(country, items: list):
    results = []
    for item in items:
        method = item.get("method", "standard")
        weight = item.get("weight_kg", 1)
        try:
            cost = quote(country, method)
            if weight > 5:
                cost += round((weight - 5) * 1.5, 2)
            results.append({"order_id": item.get("order_id"), "cost": round(cost, 2), "method": method})
        except ValueError as e:
            results.append({"order_id": item.get("order_id"), "error": str(e)})
    return results