local jdtls = require('jdtls')
local home = vim.env.HOME -- Get the home directory
local root_markers = {'gradlew', '.git', 'pom.xml'}
local root_dir = require('jdtls.setup').find_root(root_markers)
local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
local workspace_dir = '/Users/antek/project/workspaces/' .. project_name
local config = {}
config.settings = {
  java = {
    trace = { server = "off" };
    referencesCodeLens = { enabled = false };
    index = { maxProjectHierarchyDepth = 4};
    signatureHelp = { enabled = true };
    contentProvider = { preferred = 'fernflower' };
    format = {enabled = true};
    completion = {
      triggerCharacters = { ".", "@" },
      importOrder = {
        "java",
	"javax",
	"org",
	"com",
	"co",
	"io",
	"lombok"
			};
    },
    sources = {
      organizeImports = {
        starThreshold = 9999;
        staticStarThreshold = 9999;
      };
    };
    codeGeneration = {
      toString = {
        template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}"
      },
      hashCodeEquals = {
        useJava7Objects = true,
      },
      useBlocks = true,
    };
    flags = {
    	allow_incremental_sync = true,
    	server_side_fuzzy_completion = true
    };
    configuration = {
      runtimes = {
        {
          name = "JavaSE-1.8",
          path = "/Library/Java/JavaVirtualMachines/zulu8.56.0.23-ca-jdk8.0.302-macosx_aarch64",
        },
        {
          name = "JavaSE-11",
          path = "/Library/Java/JavaVirtualMachines/zulu11.62.17-ca-jdk11.0.18-macosx_aarch64",
        },
        {
          name = "JavaSE-15",
          path = "/Library/Java/JavaVirtualMachines/zulu15.34.17-ca-jdk15.0.4-macosx_aarch64",
        },
        {
          name = "JavaSE-17",
          path = "/Library/Java/JavaVirtualMachines/zulu17.40.19-ca-jdk17.0.6-macosx_aarch64"
        },
      }
    };
  };
}
--   '/Library/Java/JavaVirtualMachines/zulu17.40.19-ca-jdk17.0.6-macosx_aarch64/bin/java',
config.cmd = {
  '/Library/Java/JavaVirtualMachines/zulu21.36.17-ca-jdk21.0.4-macosx_aarch64/bin/java',
  '-Declipse.application=org.eclipse.jdt.ls.core.id1',
  '-Dosgi.bundles.defaultStartLevel=4',
  '-Declipse.product=org.eclipse.jdt.ls.core.product',
  '-Dlog.protocol=true',
  '-Dlog.level=ALL',
  '--add-modules=ALL-SYSTEM',
  '-javaagent:/usr/local/share/lombok.jar',
  '-XX:+UseParallelGC',
  '-XX:GCTimeRatio=4',
  '-XX:AdaptiveSizePolicyWeight=90',
  '-Dsun.zip.disableMemoryMapping=true',
  '-Xmx2G',
  '-Xms512m',
  '-Xlog:disable',
  '--add-opens', 'java.base/java.util=ALL-UNNAMED',
  '--add-opens', 'java.base/java.lang=ALL-UNNAMED',
  '-jar', '/Users/antek/Documents/eclipse-settings2/plugins/org.eclipse.equinox.launcher_1.6.900.v20240613-2009.jar',
  '-configuration', '/Users/antek/Documents/eclipse-settings2/config_mac_arm',
  '-data', workspace_dir,
}

local bundles = {
  vim.fn.glob("/Users/antek/dotfiles/java-debug/com.microsoft.java.debug.plugin/target/com.microsoft.java.debug.plugin-*.jar", 1),
}

-- This is the new part
vim.list_extend(bundles, vim.split(vim.fn.glob("/path/to/microsoft/vscode-java-test/server/*.jar", 1), "\n"))
config['init_options'] = {
  bundles = bundles;
}

local extendedClientCapabilities = jdtls.extendedClientCapabilities;
extendedClientCapabilities.resolveAdditionalTextEditsSupport = true;

config.init_options = {
  bundles = bundles,
  extendedClientCapabilities = jdtls.extendedClientCapabilities,
}
-- mute; having progress reports is enough
--config.handlers['language/status'] = function() end
--
-- Needed for debugging
config.on_attach = function(client, bufnr)
  require("keymaps")
  jdtls.setup_dap({hotcodereplace = 'auto'})
  require("jdtls.dap").setup_dap_main_class_configs()
  jdtls.setup.add_commands()
  local opts = { silent = true, buffer = bufnr }
  local create_command = vim.api.nvim_buf_create_user_command
--  create_command(bufnr, 'W', require('me.lsp.ext').remove_unused_imports, {
--    nargs = 0,
--  })
end
--
jdtls.start_or_attach(config)
