import requests
import json

username = "manubhav078-cyber"
url = f"https://api.github.com/users/{username}"

response = requests.get(url)

if response.status_code == 200:
    data = response.json()

    print("===== GITHUB PROFILE INFORMATION =====")
    print("Name:", data["name"])
    print("Username:", data["login"])
    print("Public Repositories:", data["public_repos"])
    print("Followers:", data["followers"])
    print("Following:", data["following"])
    print("Account Created:", data["created_at"])
else:
    print("Error fetching GitHub profile!")
