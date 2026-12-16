# git worktree 命令
```bash
# help git worktree
git worktree --help
			# usage: git worktree add [-f] [--detach] [--checkout] [--lock [--reason <string>]]
			#                         [--orphan] [(-b | -B) <new-branch>] <path> [<commit-ish>]
			#    or: git worktree list [-v | --porcelain [-z]]
			#    or: git worktree lock [--reason <string>] <worktree>
			#    or: git worktree move <worktree> <new-path>
			#    or: git worktree prune [-n] [-v] [--expire <expire>]
			#    or: git worktree remove [-f] <worktree>
			#    or: git worktree repair [<path>...]
			#    or: git worktree unlock <worktree>

```
# init bare worktree
```bash
mkdir $repoName
cd $repoName
git clone --bare $repoUrl .git
```

## add worktree
```bash
# mount an exist branch to worktree
git worktree add $folderName $branchName
# mount a new branch to worktree
git worktree add -b $newBranchName $folderName $fromBranchName
```

## remove worktree
```bash
git worktree remove $folderName
```

## others
```bash
# list worktree
git worktree list
# lock worktree
git worktree lock $folderName
# unlock worktree
git worktree unlock $folderName
# repair worktree
git worktree repair $folderName --worktree      

```
