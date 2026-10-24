import sys
import urllib.error
import urllib.request
import json
from pathlib import Path

scripts_dir = (Path(__file__).parent)
logs_dir = scripts_dir.parent/ "logs"
metric_file = f"{logs_dir}/metric.txt"


url = "https://catfact.ninja/fact"
req = urllib.request.Request(url, headers={'User-agent': 'Mozilla/5.0'})

try:
	with urllib.request.urlopen(req) as response:
		html = response.read().decode("utf-8")
		
		data = json.loads(html)
		extracted_fact = data["fact"]

		with open(metric_file, "w") as file:
			print(f"Status : {response.status}")
			file.write(extracted_fact + "\n")

except urllib.error.HTTPError as e:
	print(f"HTTP Error occured: {e.code} - {e.reason}")
	sys.exit(1)
except urllib.error.URLError as e:
	print(f"Network / Server connection failed: {e.reason}")
	sys.exit(1)
