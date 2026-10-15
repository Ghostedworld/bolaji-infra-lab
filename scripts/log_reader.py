from pathlib import Path
import os
import glob

scripts_dir = (Path(__file__).parent)
logs_dir = scripts_dir.parent/ "logs"
search_pattern = f"{logs_dir}/report_*.txt"
contents = glob.glob(search_pattern)

if contents:
	latestFile = max(contents, key=os.path.getmtime)
	with open(latestFile, "r") as file:
		last_three = file.readlines()[-3:]
		print("The last three lines of the last modified file in your log are:")
		for line in last_three:
			print(line.strip())

else:
	print("No report found!")

