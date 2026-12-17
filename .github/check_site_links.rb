# Check the generated HTML against the files that GitHub Pages will serve.
require "addressable/uri"
require "nokogiri"
require "set"
require "yaml"

root = ARGV.fetch(0, "_site")
origin = Addressable::URI.parse(YAML.safe_load_file("_config.yml").fetch("url"))
files = Dir.glob("**/*", base: root).select { |path| File.file?(File.join(root, path)) }.to_set
pages = files.grep(/\.html$/)
abort "Missing site index" unless files.include?("index.html")

missing = Set.new
checked = 0
pages.each do |page|
  base = origin.join("/#{page}")
  doc = Nokogiri::HTML5(File.read(File.join(root, page), encoding: "UTF-8"))
  doc.css("[href], [src], [poster], [action], [srcset]").each do |node|
    urls = node.attributes.values_at("href", "src", "poster", "action").compact.map(&:value)
    if node["srcset"] && !node["srcset"].start_with?("data:")
      urls.concat(node["srcset"].split(",").map { |candidate| candidate.split.first })
    end
    urls.compact.each do |url|
      next if url.empty? || url.start_with?("#", "data:", "mailto:", "tel:", "javascript:")

      target = base.join(url)
      next unless target.host == origin.host

      path = Addressable::URI.unencode(target.path).delete_prefix("/")
      path += "index.html" if path.empty? || path.end_with?("/")
      checked += 1
      next if files.include?(path) || files.include?("#{path}/index.html")

      missing << "#{page}:#{node.line} links to missing file #{url}"
    end
  end
end

puts "Checked #{checked} local links in #{pages.size} HTML files."
abort "No local links found" if checked.zero?
abort missing.to_a.join("\n") unless missing.empty?
