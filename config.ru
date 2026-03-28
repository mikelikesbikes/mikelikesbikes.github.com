require "rack"

system("bundle", "exec", "jekyll", "build") || abort("Jekyll build failed!")

site_root = File.expand_path("_site", __dir__)

app = Rack::Builder.new do
  use Rack::Deflater
  run Rack::Files.new(site_root)
end

run app
