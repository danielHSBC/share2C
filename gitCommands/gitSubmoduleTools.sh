#!/bin/bash
execParm=$1

notes(){
  # add module
  git config -f .gitmodules submodule.jenkins.branch master
}

gitPush(){
    # 1. 所有子模块更新到远程 dev 最新
    git submodule update --remote --recursive --init --merge
    # 2. 子模块内部如有修改，提交推送子模块自己的 dev（按需）
    git submodule foreach --recursive 'git add . && git commit -m "submodule merge" || true && git push  || true'
    # 3. 主仓库记录子模块新 commit
    git add .
    git commit -m "bump all submodules merge"
    git push
}
gitPull(){
    git pull
    git submodule update --remote --recursive --init --merge

}
main(){
    if [ "$execParm" == "push" ]; then
        gitPush
    elif [ "$execParm" == "pull" ]; then
        gitPull
    else
        echo "Usage: $0 {push|pull}"
    fi
}

main "$@"
