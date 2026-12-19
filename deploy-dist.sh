#!/bin/bash
# ponytail: self-heal fork dist clobbered by pi/npm updates; ceiling = fork gains a second marker besides buildDurableMessageBody
INST=/root/.pi/agent/npm/node_modules/piscord/dist
grep -q buildDurableMessageBody "$INST/discord/client.js" 2>/dev/null && exit 0
rsync -a --delete /root/pidiscord-fork/dist/ "$INST/"
