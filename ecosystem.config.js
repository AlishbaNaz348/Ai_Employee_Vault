module.exports = {
  apps: [{
    name: 'filesystem-watcher',
    script: './src/watchers/filesystem_watcher.py',
    interpreter: 'C:/Users/HP/AppData/Local/Programs/Python/Python312/python.exe',
    instances: 1,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    env: {
      NODE_ENV: 'production',
      PYTHONPATH: './src'
    }
  }, {
    name: 'gmail-watcher',
    script: './src/watchers/gmail_watcher.py',
    interpreter: 'C:/Users/HP/AppData/Local/Programs/Python/Python312/python.exe',
    instances: 1,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    env: {
      NODE_ENV: 'production',
      PYTHONPATH: './src'
    }
  }, {
    name: 'whatsapp-watcher',
    script: './src/watchers/whatsapp_watcher.py',
    interpreter: 'C:/Users/HP/AppData/Local/Programs/Python/Python312/python.exe',
    instances: 1,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    env: {
      NODE_ENV: 'production',
      PYTHONPATH: './src'
    }
  }, {
    name: 'orchestrator',
    script: './src/orchestrator/orchestrator.py',
    interpreter: 'C:/Users/HP/AppData/Local/Programs/Python/Python312/python.exe',
    instances: 1,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    env: {
      NODE_ENV: 'production',
      PYTHONPATH: './src'
    }
  }, {
    name: 'approval-handler',
    script: './src/orchestrator/approval_handler.py',
    interpreter: 'C:/Users/HP/AppData/Local/Programs/Python/Python312/python.exe',
    instances: 1,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    env: {
      NODE_ENV: 'production',
      PYTHONPATH: './src'
    }
  }]
};