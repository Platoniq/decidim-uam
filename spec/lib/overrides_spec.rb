# frozen_string_literal: true

require "rails_helper"

# We make sure that the checksum of the file overridden is the same
# as the expected. If this test fails, it means that the overridden
# file should be updated to match any change/bug fix introduced in the core
checksums = [
  {
    package: "decidim-core",
    files: {
      # cell views overridden to add the student badge
      "/app/cells/decidim/author/badge.erb" => "229d4ea78d53e181801b7d43f150da1f",
      "/app/cells/decidim/author_cell.rb" => "99a5c464093cc4836088a77ba17ea129",
      "/app/cells/decidim/profile/badge.erb" => "2780148e5dc37ebbd30dd59f06587844",
      "/app/cells/decidim/profile_cell.rb" => "0d62e1c4463ea47b4aa799d8c7eef4ce",
      "/app/cells/decidim/user_profile/show.erb" => "c012fd9c5e5e7753f471660d92a6eb8e",
      "/app/cells/decidim/user_profile_cell.rb" => "0f20d006ccf4df77c59e3a2333a28a10",
      # avoid CSRF issue with SAML
      "/app/controllers/decidim/devise/omniauth_registrations_controller.rb" => "1331478e07f5f0996fa0e06675115b97",
      # extended with Decidim::UserOverride (students scope, student? predicate)
      "/app/models/decidim/user.rb" => "2e470cc67129852bc0dd061a57ed754c",
      # views
      "/app/views/layouts/decidim/footer/_mini.html.erb" => "c67cc97db27cdcf926f60682e399f688",
      # Tailwind config override (custom fonts)
      "/lib/decidim/assets/tailwind/tailwind.config.js.erb" => "a26586e9ac9605b8cb73f198ac0ca0b9"
    }
  },
  {
    package: "decidim-participatory_processes",
    files: {
      # source view for the custom process phases content block cell
      "/app/cells/decidim/participatory_processes/process_step/show.erb" => "0dfad762b24f974548b6af32a1cb65eb"
    }
  }
]

describe "Overridden files", type: :view do
  checksums.each do |item|
    # rubocop:disable RSpec/LeakyLocalVariable -- the gem path is looked up once, when the file loads
    spec = Gem::Specification.find_by_name(item[:package])
    # rubocop:enable RSpec/LeakyLocalVariable
    item[:files].each do |file, signature|
      next unless spec

      it "#{spec.gem_dir}#{file} matches checksum" do
        expect(md5("#{spec.gem_dir}#{file}")).to eq(signature)
      end
    end
  end

  private

  def md5(file)
    Digest::MD5.hexdigest(File.read(file))
  end
end
