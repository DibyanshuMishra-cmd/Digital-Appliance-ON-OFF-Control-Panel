# Upload from VS Code (Windows)
Install Git from https://git-scm.com/download/win and restart VS Code. Extract the ZIP and open the Group8_GitHub_Repository folder. Create an empty repository on https://github.com/new (do not initialise README, license or gitignore). In VS Code Terminal run:

```powershell
git --version
git config --global user.name "Your Name"
git config --global user.email "Your GitHub email"
git init
git add .
git commit -m "Initial Group 8 FPGA project submission"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/Digital-Appliance-ON-OFF-Control-Panel.git
git push -u origin main
```
Replace the username and email with your own. Sign in through the browser if prompted. Verify the repository files on GitHub. Use a public repository or explicitly grant evaluators access. Submit the repository URL, not the ZIP URL. For subsequent changes: `git add .`, `git commit -m "Update project files"`, `git push`.
