pragma Singleton

import qs
import QtQuick
import Quickshell

Singleton {
    id: root

    function runSystemUpdate() {
        Quickshell.execDetached([
            "kitty", "--hold",
            "fish", "-i", "-l", "-c",
            "if type -q yay; yay -Syu --combinedupgrade=false; else if type -q paru; paru -Syu; else; sudo pacman -Syu; end"
        ])
        Qt.callLater(() => GlobalStates.settingsOpen = false)
    }

    function runUpdateDots() {
        const updateScript = `
            DIR="$HOME/.config/quickshell/end4-pC"
            cd "$DIR"

            echo "=== 正在检查并更新 end4-pC 上游代码 ==="

            # 确保 upstream 远程源正确且禁止推送到官方仓库
            if ! git remote get-url upstream &>/dev/null; then
                git remote add upstream https://github.com/pctrade/end4-pC.git
            fi
            git remote set-url --push upstream "DISABLE_PUSH_TO_UPSTREAM"

            # 检查是否有未提交的更改
            STASHED=0
            if ! git diff-index --quiet HEAD --; then
                echo "⚠️ 检测到当前工作区有未提交的代码，正在自动暂存 (stash)..."
                git stash push -m "Auto-stashed before update $(date +'%Y-%m-%d %H:%M:%S')"
                STASHED=1
            fi

            echo "正在获取上游最新提交 (git fetch upstream)..."
            git fetch upstream

            echo "正在合并上游更新 (git merge upstream/main)..."
            if git merge --no-edit upstream/main; then
                echo "✅ 上游更新合并成功！"
                if [ "$STASHED" = "1" ]; then
                    echo "正在恢复先前暂存的本地修改..."
                    git stash pop || echo "⚠️ 恢复暂存内容时出现冲突，请检查 git status。"
                fi
                echo "正在重启 Quickshell..."
                killall qs 2>/dev/null || true
                sleep 0.5
                setsid qs -c end4-pC >/tmp/qs.log 2>&1 < /dev/null &
                disown
                echo "🎉 更新并重启成功！"
            else
                echo ""
                echo "❌ 检测到代码合并冲突 (Merge Conflicts)！"
                echo "你的本地个性化修改与上游变更有重叠。"
                echo "--------------------------------------------------------"
                git status -s
                echo "--------------------------------------------------------"
                echo "💡 冲突处理指引："
                echo "1. 请在编辑器中打开上述标有 'UU' 的冲突文件，保留你的代码或选择合并。"
                echo "2. 解决所有冲突后，执行: git add . && git commit"
                echo "3. 若想放弃本次更新并恢复到更新前，请执行: git merge --abort"
                echo "--------------------------------------------------------"
            fi
        `

        Quickshell.execDetached(["kitty", "--hold", "bash", "-c", updateScript])
        Qt.callLater(() => GlobalStates.settingsOpen = false)
    }
}
