require "rack"

system("bundle", "exec", "jekyll", "build") || abort("Jekyll build failed!")

SITE_ROOT = File.expand_path("_site", __dir__)
CACHE_CONTROL = "public, max-age=3600"

app = lambda { |env|
  path = Rack::Utils.clean_path_info(env["PATH_INFO"])

  file = File.join(SITE_ROOT, path)
  file = File.join(file, "index.html") if File.directory?(file)

  if File.file?(file)
    type = Rack::Mime.mime_type(File.extname(file), "text/html")
    [200, { "content-type" => type, "cache-control" => CACHE_CONTROL }, [File.read(file)]]
  else
    [404, { "content-type" => "text/html" }, ["Not Found"]]
  end
}

run app
