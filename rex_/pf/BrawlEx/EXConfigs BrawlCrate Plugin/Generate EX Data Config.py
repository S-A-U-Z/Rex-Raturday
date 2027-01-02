__author__ = "mawwwk"
__version__ = "1.0"

from mawwwkLib import *

SCRIPT_TITLE = "Generate EX Data Config.pac"

# Names of ARC nodes and also subfolders inside the selected directory.
# Order corresponds to the order of ARC nodes.
SUBFOLDER_NAMES = [
	"FighterConfig",
	"SlotConfig",
	"CSSSlotConfig",
	"CosmeticConfig"
]

def getIndexFromFilename(path):
	return int(path[-6:-4], 16) # Last 2 chars before ".dat" file extension, convert to base-16

def importBinary(arcNode, path):
	
	# Import using NodeFactory
	dataNode = NodeFactory.FromFile(None, path)
	dataNode.FileType = ARCFileType.MiscData
	
	# Add as child and set FileIndex based on file name (convert hex to dec)
	arcNode.AddChild(dataNode)
	dataNode.FileIndex = getIndexFromFilename(path)

def main():
	BrawlAPI.CloseFile()
	
	# Initial prompt
	msg = "Select EX data config folder.\n\nThis folder should contain subfolders named CosmeticConfig, CSSSlotConfig, FighterConfig, and SlotConfig."
	if not BrawlAPI.ShowOKCancelPrompt(msg, SCRIPT_TITLE):
		return
	
	# Prompt for data root directory
	dataDir = BrawlAPI.OpenFolderDialog("Select Ex config folder")
	if not dataDir:
		return
	
	# Create new ARC
	BrawlAPI.New[ARCNode]()
	BrawlAPI.RootNode.Name = "ExConfigs"
	rootWrapper = BrawlAPI.RootNodeWrapper
	
	# Create new child ARC for each data subfolder
	for name in SUBFOLDER_NAMES:
		childArc = rootWrapper.NewARC()
		childArc.Name = name
		childArc.FileIndex = childArc.Index
		
		# Import data files
		subfolderPath = dataDir + "\\" + name + "\\"
		for file in getFiles(subfolderPath, ".dat"):
			importBinary(childArc, file)
	
	BrawlAPI.ShowMessage("Complete.", SCRIPT_TITLE)

main()
