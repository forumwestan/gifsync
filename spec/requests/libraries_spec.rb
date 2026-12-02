# frozen_string_literal: true

RSpec.describe "Westan GIF library" do
  fab!(:member, :user)
  fab!(:other_member, :user)
  let(:path) { "/westan-gifs/users/#{member.id}.json" }
  let(:first_url) { "https://example.org/first.gif" }
  let(:second_url) { "https://example.org/media?format=gif" }

  it "combines libraries from different sessions and accepts retries" do
    sign_in(member)
    post path, params: { urls: [first_url] }
    expect(response.parsed_body.fetch("added")).to eq(1)
    post path, params: { urls: [first_url, second_url] }
    expect(response.parsed_body.fetch("added")).to eq(1)
    get path
    expect(response.parsed_body.fetch("urls")).to eq([second_url, first_url])
  end

  it "allows only the owner to read or add entries" do
    get path
    expect(response).not_to be_successful
    sign_in(other_member)
    get path
    expect(response).not_to be_successful
    post path, params: { urls: [first_url] }
    expect(response).not_to be_successful
    expect(WestanGifSync::Entry.count).to eq(0)
  end

  it "rejects an invalid batch without partially saving it" do
    sign_in(member)
    post path, params: { urls: [first_url, "https://example.org/file.txt"] }
    expect(response.status).to eq(400)
    expect(WestanGifSync::Entry.count).to eq(0)
  end
end
