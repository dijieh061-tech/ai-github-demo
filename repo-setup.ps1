# Create a GitHub repo and push local demo project
$repoName = 'ai-github-demo'
$githubToken = $env:GITHUB_TOKEN
if (-not $githubToken) {
  Write-Error 'GITHUB_TOKEN not found in environment.'
  exit 1
}

Set-Location 'C:\Users\gin91\ai-github-demo'

# Initialize git repo if needed
if (-not (Test-Path '.git')) {
  git init
}

git add .
git commit -m 'Initial AI+GitHub demo project'

# Create GitHub repo using gh CLI
$createArgs = @('repo', 'create', $repoName, '--public', '--source=.', '--remote=origin', '--push')
& 'C:\Program Files\GitHub CLI\gh.exe' @createArgs
