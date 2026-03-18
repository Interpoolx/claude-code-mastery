import threading

_lock = threading.Lock()

_stock = {}
_reserved = {}
_log = []

def load(items: dict):
    with _lock:
        for sku, qty in items.items():
            _stock[sku] = _stock.get(sku, 0) + qty
            _reserved.setdefault(sku, 0)
            _log.append(("load", sku, qty))

def available(sku):
    with _lock:
        return max(0, _stock.get(sku, 0) - _reserved.get(sku, 0))

def reserve(order_id, items: dict):
    with _lock:
        for sku, qty in items.items():
            avail = _stock.get(sku, 0) - _reserved.get(sku, 0)
            if avail < qty:
                raise RuntimeError(f"insufficient stock for {sku}: need {qty}, have {avail}")
        for sku, qty in items.items():
            _reserved[sku] = _reserved.get(sku, 0) + qty
            _log.append(("reserve", order_id, sku, qty))

def commit(order_id, items: dict):
    with _lock:
        for sku, qty in items.items():
            if _reserved.get(sku, 0) < qty:
                raise RuntimeError(f"cannot commit unreserved stock for {sku}")
        for sku, qty in items.items():
            _stock[sku] -= qty
            _reserved[sku] -= qty
            _log.append(("commit", order_id, sku, qty))

def cancel(order_id, items: dict):
    with _lock:
        for sku, qty in items.items():
            _reserved[sku] = max(0, _reserved.get(sku, 0) - qty)
            _log.append(("cancel", order_id, sku, qty))

def snapshot():
    with _lock:
        return {
            sku: {
                "stock": _stock.get(sku, 0),
                "reserved": _reserved.get(sku, 0),
                "available": max(0, _stock.get(sku, 0) - _reserved.get(sku, 0))
            }
            for sku in _stock
        }

def audit_log():
    with _lock:
        return list(_log)