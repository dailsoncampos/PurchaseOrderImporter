require_relative "purchase_order_importer_service"

PurchaseOrderService.import("pedido.xls")
PurchaseOrderService.import("pedido.xml")
PurchaseOrderService.import("pedido.pdf")
