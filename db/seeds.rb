Prison.destroy_all

prison = Prison.create!(
  name: "Alcatraz",
  banner_url: "https://upload.wikimedia.org/wikipedia/commons/1/17/Alcatraz_2021.jpg",
)

Criminal.create!(
  name: "Gary",
  image_url: "https://github.com/Gazwai.png",
  prison: prison,
)
Criminal.create!(
  name: "Gary_1",
  image_url: "https://github.com/Gazwai.png",
  prison: prison,
)
Criminal.create!(
  name: "Gary_3",
  image_url: "https://github.com/Gazwai.png",
  prison: prison,
)
Criminal.create!(
  name: "Gary_83",
  image_url: "https://github.com/Gazwai.png",
  prison: prison,
)
