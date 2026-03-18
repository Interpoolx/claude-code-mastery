import datetime

PLANS = {
    "free": 0,
    "starter": 29,
    "pro": 99,
    "enterprise": 499
}

TAX_RATES = {
    "US": 0.08,
    "UK": 0.20,
    "DE": 0.19,
    "IN": 0.18,
    "default": 0.0
}

def calc(uid, plan, country, months=1, coupon=None):
    if plan not in PLANS:
        raise ValueError(f"bad plan: {plan}")
    base = PLANS[plan] * months
    if coupon == "HALF":
        base = base * 0.5
    elif coupon == "FREE30":
        base = max(0, base - 30)
    elif coupon is not None:
        raise ValueError(f"unknown coupon: {coupon}")
    rate = TAX_RATES.get(country, TAX_RATES["default"])
    tax = round(base * rate, 2)
    total = round(base + tax, 2)
    return {"uid": uid, "plan": plan, "base": base, "tax": tax, "total": total}

def invoice(uid, plan, country, months=1, coupon=None):
    data = calc(uid, plan, country, months, coupon)
    now = datetime.datetime.utcnow()
    due = now + datetime.timedelta(days=30)
    return {
        **data,
        "invoice_date": now.strftime("%Y-%m-%d"),
        "due_date": due.strftime("%Y-%m-%d"),
        "status": "unpaid"
    }

def apply_payment(invoice_obj, amount_paid):
    if amount_paid <= 0:
        raise ValueError("payment must be positive")
    if amount_paid >= invoice_obj["total"]:
        invoice_obj["status"] = "paid"
        invoice_obj["overpayment"] = round(amount_paid - invoice_obj["total"], 2)
    else:
        invoice_obj["status"] = "partial"
        invoice_obj["balance_due"] = round(invoice_obj["total"] - amount_paid, 2)
    return invoice_obj

def upgrade(uid, current_plan, new_plan, country, days_remaining):
    if PLANS.get(new_plan, -1) <= PLANS.get(current_plan, -1):
        raise ValueError("new plan must be higher tier than current")
    daily_current = PLANS[current_plan] / 30
    credit = round(daily_current * days_remaining, 2)
    new_monthly = PLANS[new_plan]
    owed = round(new_monthly - credit, 2)
    rate = TAX_RATES.get(country, TAX_RATES["default"])
    tax = round(max(owed, 0) * rate, 2)
    return {"uid": uid, "credit": credit, "owed": max(owed, 0), "tax": tax, "total": round(max(owed, 0) + tax, 2)}