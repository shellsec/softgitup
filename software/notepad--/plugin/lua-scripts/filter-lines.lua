--[[
headinfo-begin
ScriptName=FilterLines
Desc=根据当前选中文本筛选行、设置书签或删除行
Author=feblb
Version=1.1
Comment=先选中一段文本作为关键词，按模式筛选到新页签、给匹配的行设置书签，或直接删除匹配的行。
comboxPara1=筛选包含选中文本的行,筛选包含选中文本的行（忽略大小写）,筛选不包含选中文本的行,筛选不包含选中文本的行（忽略大小写）,给包含选中文本的行设置书签,给包含选中文本的行设置书签（忽略大小写）,删除包含选中文本的行,删除包含选中文本的行（忽略大小写）
comboxPara1Desc=筛选结果输出到新页签，不改变当前文档|筛选结果输出到新页签，不改变当前文档|筛选结果输出到新页签，不改变当前文档|筛选结果输出到新页签，不改变当前文档|设置书签后，可以使用“查找-书签-删除书签行/删除未标记行”进一步处理|设置书签后，可以使用“查找-书签-删除书签行/删除未标记行”进一步处理|直接修改当前文档，可Ctrl+Z撤销|直接修改当前文档，可Ctrl+Z撤销
headinfo-end
]]

-- 功能索引 arg[1]（默认 0）：
--   0=包含（区分大小写）          1=包含（忽略大小写）
--   2=不包含（区分大小写）        3=不包含（忽略大小写）
--   4=书签：包含（区分大小写）    5=书签：包含（忽略大小写）
--   6=删除：包含（区分大小写）    7=删除：包含（忽略大小写）
local mode = tonumber(arg[1]) or 0

-- 书签 marker ID（Scintilla 标准书签 ID）
local BOOKMARK_MARKER = 1
-- Scintilla 消息号
local SCI_MARKERADD = 2043

local ed = ndd.editor()
if ed == nil then
    print("没有打开的编辑器")
    return
end

-- 获取当前选中的文本作为关键词
local keyword = ed:get_selected_text()
if keyword == nil or keyword == "" then
    print("请先选中一段文本作为关键词")
    return
end

-- 清理首尾空白，多行选区只取第一行
keyword = keyword:gsub("^%s+", ""):gsub("%s+$", "")
keyword = keyword:match("^[^\n]*") or keyword

if keyword == "" then
    print("选中的文本为空白，请重新选择")
    return
end

-- 获取编辑器全部文本
local editText = ed:get_text()
if editText == "" then
    print("编辑器内容为空")
    return
end

-- 统一换行符并分割成行
local normalized = editText:gsub("\r\n", "\n"):gsub("\r", "\n")
local lines = {}
for line in (normalized .. "\n"):gmatch("([^\n]*)\n") do
    table.insert(lines, line)
end

if #lines == 0 then
    print("编辑器内容为空")
    return
end

-- 解析模式
local isBookmarkMode = (mode == 4 or mode == 5)
local isDeleteMode   = (mode == 6 or mode == 7)
local ignoreCase     = (mode == 1 or mode == 3 or mode == 5 or mode == 7)
local exclude        = (mode == 2 or mode == 3)

-- 用于比较的关键词
local keyForMatch = ignoreCase and keyword:lower() or keyword

-- ============ 书签模式 ============
if isBookmarkMode then
    local marked = 0
    local failed = 0
    for i = 1, #lines do
        local haystack = ignoreCase and lines[i]:lower() or lines[i]
        local has = haystack:find(keyForMatch, 1, true) ~= nil
        if has then
            -- 行号要转成 0-based
            local ok = pcall(function() ed:send(SCI_MARKERADD, i - 1, BOOKMARK_MARKER) end)
            if ok then
                marked = marked + 1
            else
                failed = failed + 1
            end
        end
    end

    local modeText = "给包含选中文本的行设置书签"
    if ignoreCase then
        modeText = modeText .. "（忽略大小写）"
    end
    print(string.format("关键词：「%s」  模式：%s  共设置书签 %d 个\n您可以使用「查找 - 书签 - 复制/剪切/删除书签行」等菜单项做进一步处理",
        keyword, modeText, marked))
    if failed > 0 then
        print(string.format("（有 %d 行设置书签失败）", failed))
    end
    return
end

-- ============ 删除模式 ============
if isDeleteMode then
    if not ed.set_text then
        print("当前编辑器不支持写入文本，无法执行删除操作")
        return
    end

    -- 检测原文档换行风格，删除后保持原样
    local newline = "\n"
    if editText:find("\r\n", 1, true) then
        newline = "\r\n"
    elseif editText:find("\r", 1, true) then
        newline = "\r"
    end

    local kept = {}
    local removed = 0
    for i = 1, #lines do
        local haystack = ignoreCase and lines[i]:lower() or lines[i]
        local has = haystack:find(keyForMatch, 1, true) ~= nil
        if has then
            removed = removed + 1
        else
            table.insert(kept, lines[i])
        end
    end

    if removed == 0 then
        print(string.format("没有找到包含「%s」的行，未做修改", keyword))
        return
    end

    local result = table.concat(kept, newline)

    ed:begin_undo()
    ed:delete_range(0, #editText)
    ed:insert_at_pos(0, result)
    ed:end_undo()

    pcall(function()
        ed:set_empty_sel(#result)
    end)

    local modeText = "删除包含选中文本的行"
    if ignoreCase then
        modeText = modeText .. "（忽略大小写）"
    end
    print(string.format("关键词：「%s」  模式：%s  共删除 %d 行",
        keyword, modeText, removed))
    if result == "" then
        print("所有行均含关键词，编辑器内容已清空")
    else
        print("原文档已就地更新，可按 Ctrl+Z 撤销本次操作")
    end
    return
end

-- ============ 筛选模式 ============
local filtered = {}
for i = 1, #lines do
    local haystack = ignoreCase and lines[i]:lower() or lines[i]
    local has = haystack:find(keyForMatch, 1, true) ~= nil
    local keep
    if exclude then
        keep = not has
    else
        keep = has
    end
    if keep then
        table.insert(filtered, lines[i])
    end
end

if #filtered == 0 then
    if exclude then
        print(string.format("所有行都包含「%s」，没有可保留的行", keyword))
    else
        print(string.format("没有找到包含「%s」的行", keyword))
    end
    return
end

local result = table.concat(filtered, "\n")

-- 创建新页签
local countBefore = ndd.get_editor_count()
ndd.new_editor()
local countAfter = ndd.get_editor_count()

local newEd = nil
if countAfter > countBefore then
    newEd = ndd.get_editor(countAfter - 1)
end
if newEd == nil then newEd = ndd.editor() end
if newEd == nil then newEd = ndd.get_editor(countAfter - 1) end

if newEd and newEd.set_text then
    newEd:set_text(result)
    local modeText = exclude and "不包含" or "包含"
    if ignoreCase then
        modeText = modeText .. "（忽略大小写）"
    end
    print(string.format(
        "关键词：「%s」  模式：%s  共筛选出 %d 行，已在新页签中显示",
        keyword, modeText, #filtered
    ))
else
    print("新页签已创建，但未能获取其编辑器对象，结果未写入。")
end