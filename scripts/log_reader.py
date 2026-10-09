import os
import glob

contents = glob.glob("../logs/*")
if contents:
	latestFile = max(contents, key=os.path.getmtime)
	with open(latestFile, "r") as file:
		last_three = file.readlines()[-3:]
		print("The last three lines in your most recently modified file in your log are:")
		for line in last_three:
			print(line.strip())
					
else:
	print("No report found!")


