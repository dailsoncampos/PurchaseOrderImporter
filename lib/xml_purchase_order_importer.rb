require_relative "purchase_order_importer"

class XmlPurchaseOrderImporter < PurchaseOrderImporter
  def import(file)
    puts "Importando pedido de compra a partir de XML: #{file}"
    { order_number: "456", total: 2000.0 }
  end
end
