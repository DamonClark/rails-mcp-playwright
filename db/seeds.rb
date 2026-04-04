# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

[
  { title: "Welcome to Playwright MCP", body: "This is the first post in our demo Rails app. Playwright MCP lets AI assistants control a real browser." },
  { title: "What is MCP?", body: "MCP (Model Context Protocol) is an open standard that lets AI models use external tools and services." },
  { title: "Rails + AI", body: "Rails 8 is a great pairing with AI tooling. This project shows how Claude can browse and interact with your app." }
].each do |attrs|
  Post.find_or_create_by!(title: attrs[:title]) { |p| p.body = attrs[:body] }
end
