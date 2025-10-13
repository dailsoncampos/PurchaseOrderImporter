require_relative "purchase_order_importer"

class PdfPurchaseOrderImporter < PurchaseOrderImporter
  def import(file)
    puts "Importando pedido de compra a partir de PDF: #{file}"
    { order_number: "789", total: 3000.0 }
  end
end
