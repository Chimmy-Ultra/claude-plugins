# claude-plugins

個人 Claude Code 插件庫。

## 目前收錄的 Skills

### kostolany-commodities

以 André Kostolany (科斯托蘭尼) 為主聲音，配合 Jesse Livermore、Paul Tudor Jones、Linda Raschke、Peter Brandt 四位大師框架，分析農產品期貨（穀物與軟性商品）。教方法論（pattern / setup / rule），不給具體買賣點位。

---

## 安裝方法（在任何裝置的 Claude Code）

```
/plugin marketplace add Chimmy-Ultra/claude-plugins
/plugin install justin-plugins@Chimmy-Ultra/claude-plugins
```

安裝後重啟 Claude Code，skill 會自動依 description 觸發。

## 更新

repo 有更新後：

```
/plugin update justin-plugins
```

## 本地開發

- 本機 skill 路徑：`~/.claude/skills/` （開發中 / 未發佈）
- Plugin 路徑：此 repo 的 `skills/` 下
- 改完 `skills/` 的內容後 `git push`，其他裝置跑 `/plugin update` 同步

## 未來加新 skill

在 `skills/` 下建新資料夾（含 `SKILL.md` + 可選的 `references/`），push 即可。
