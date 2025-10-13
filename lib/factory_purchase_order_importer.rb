require_relative "xls_purchase_order_importer"
require_relative "xml_purchase_order_importer"
require_relative "pdf_purchase_order_importer"

class PurchaseOrderImporterFactory
  def self.build(file)
    case File.extname(file).downcase
    when ".xls"
      XlsPurchaseOrderImporter.new
    when ".xml"
      XmlPurchaseOrderImporter.new
    when ".pdf"
      PdfPurchaseOrderImporter.new
    else
      raise "Formato de arquivo não suportado: #{file}"
    end
  end
end
