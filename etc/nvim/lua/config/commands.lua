local function curdate()
    -- Get the current date in dd-mm-yyyy format
    local current_date = os.date("%d-%m-%Y")
    -- Insert the date at the cursor position

    vim.api.nvim_put({ tostring(current_date) }, 'c', true, true)
end

-- Create a Neovim command to insert the current date
vim.api.nvim_create_user_command(
    'Curdate',
    curdate,
    { desc = "Insert current date in the format dd-mm-yyyy" }
)
