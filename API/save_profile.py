import requests
import json

username = "manubhav078-cyber"
url = f"https://api.github.com/users/{username}"

response = requests.get(url)

if response.status_code == 200:
    data = response.json()

    with open("API/github_profile_saved.json", "w") as file:
        json.dump(data, file, indent=4)

    print("GitHub profile data saved successfully!")
else:
    print("Failed to fetch profile:", response.status_code)

