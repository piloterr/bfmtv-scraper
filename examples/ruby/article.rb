# BFM Économie Article API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby article.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/bfmtv/article")
uri.query = URI.encode_www_form('query' => 'https://www.bfmtv.com/economie/economie-social/david-lisnard-voudrait-il-privatiser-la-secu-il-faut-fouiller-dans-son-site-de-campagne-pour-decouvrir-ce-qu-il-veut-faire-s-inspirer-du-modele-neerlandais_AV-202612040106.html')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
