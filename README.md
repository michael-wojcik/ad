# ad

A simple bash tool to create files or directories based on trailing slash convention.

## What it does

- `ad file.txt` - creates a file (and any necessary parent directories)
- `ad dir/` - creates a directory
- `ad path/to/file.js` - creates nested directory structure and file

## Installation

### Option 1: Use the installer (recommended)
```bash
curl -sSL https://raw.githubusercontent.com/michael-wojcik/ad/main/install.sh | bash
```

### Option 2: Manual installation
1. Download the `ad` script
2. Make it executable: `chmod +x ad`
3. Move it to your PATH: `sudo mv ad /usr/local/bin/`

### Option 3: Source as function
Add to your shell config (`.bashrc`, `.zshrc`, etc.):
```bash
source /path/to/ad
```

## Usage Examples

```bash
# Create a single file
ad index.html

# Create a directory
ad assets/

# Create nested structure with file
ad src/components/Button.jsx
# Creates: src/components/ directory and Button.jsx file

# Create nested directories
ad src/styles/components/
# Creates: src/styles/components/ directory structure
```

## How it works

The tool uses a simple convention:
- If the path ends with `/`, it creates a directory
- If the path doesn't end with `/`, it creates a file
- Parent directories are automatically created as needed

## Requirements

- Bash 3.0 or higher
- Standard Unix utilities (`mkdir`, `touch`, `dirname`)

## License

MIT License - see LICENSE file for details.