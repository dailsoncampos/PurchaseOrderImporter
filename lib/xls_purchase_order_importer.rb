require_relative "purchase_order_importer"

class XlsPurchaseOrderImporter < PurchaseOrderImporter
  def import(file)
    puts "Importando pedido de compra a partir de XLS: #{file}"
    { order_number: "123", total: 1000.0 }
  end
end
