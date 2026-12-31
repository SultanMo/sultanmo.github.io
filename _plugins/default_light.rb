# First visits open in light mode, whatever the visitor's system setting. al-folio's theme.js follows the
# system until a choice is stored, so this stores "light" before theme.js runs. The switch in the top bar
# still changes it, and the visitor's own choice is kept.
module DefaultLight
  TAG = %(<script>try{localStorage.getItem("theme")||localStorage.setItem("theme","light")}catch(e){}</script>).freeze

  def self.apply(doc)
    return unless doc.respond_to?(:output_ext) && doc.output_ext == ".html"
    return if doc.output.nil? || doc.output.include?(TAG)

    doc.output = doc.output.sub(/<head(\s[^>]*)?>/i) { |head| "#{head}\n#{TAG}" }
  end
end

Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  DefaultLight.apply(doc)
end
