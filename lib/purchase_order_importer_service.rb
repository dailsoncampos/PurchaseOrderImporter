require_relative "factory_purchase_order_importer"

class PurchaseOrderService
  def self.import(file)
    importer = PurchaseOrderImporterFactory.build(file)
    order_data = importer.import(file)

    puts "Pedido importado com sucesso: #{order_data}"
  end
end
