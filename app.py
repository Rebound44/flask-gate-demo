"""Inventory API: a small Flask service used by the client's storefront."""

from flask import Flask, abort, jsonify

app = Flask(__name__)

ITEMS = {
    1: {"id": 1, "name": "USB-C cable", "stock": 42},
    2: {"id": 2, "name": "Laptop stand", "stock": 7},
    3: {"id": 3, "name": "Wireless mouse", "stock": 0},
}


@app.get("/version")
def version():
    return jsonify(service="inventory-api", version="1.1.0")


@app.get("/health")
def health():
    return jsonify(status="ok")


@app.get("/items")
def list_items():
    return jsonify(list(ITEMS.values()))


@app.get("/items/<int:item_id>")
def get_item(item_id: int):
    item = ITEMS.get(item_id)
    if item is None:
        abort(404)
    return jsonify(item)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
