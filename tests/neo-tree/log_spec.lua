pcall(require, "luacov")

describe("log", function()
  it("should not crash when debug.getinfo returns nil", function()
    -- Regression test for #1878
    -- When nvim is run with -c commands, debug.getinfo(4) can return nil
    local root_dir = vim.fs.find("neo-tree.nvim", { upward = true, limit = 1 })[1]
    assert(root_dir, "Could not find neo-tree.nvim root directory")

    local result = vim.fn.system(
      string.format('cd "%s" && nvim -c "Neotree show" -c "normal H" -c "qa!" 2>&1', root_dir)
    )

    local has_error = result:match("attempt to index local 'info'")
    assert.is_nil(has_error, "log should handle nil from debug.getinfo")
  end)
end)
