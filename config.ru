require "rack"

system("bundle", "exec", "jekyll", "build") || abort("Jekyll build failed!")

site_root = File.expand_path("_site", __dir__)
files = Rack::Files.new(site_root)

app = Rack::Builder.new do
  use Rack::Deflater
  run lambda { |env|
    path = env["PATH_INFO"]
    full_path = File.join(site_root, Rack::Utils.clean_path_info(path))
    env["PATH_INFO"] = File.join(path, "index.html") if File.directory?(full_path)
    files.call(env)
  }
end

run app
