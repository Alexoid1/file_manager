class DocumentProcessingJob < ApplicationJob
  queue_as :default

  def perform(document_id)
    document = Document.find(document_id)
    puts "Processing document: #{document.title}"
    # Simulate time-consuming task
    sleep 5
    puts "Finished processing document: #{document.title}"
  end
end
