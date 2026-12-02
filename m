Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252350;
	b=edXdr/HdmBjjP1BtL1KDC5uAyTV4n2asFss6DdCu+eVv+kHgd1xjYxd8Bs7dPhOVxs8P
	 RrccqnjCZuv50PYHzNATEry7a2/VhjrbUtTxEa8ygDGiEIuKg0m17BatgSDUCjr+BoecQ
	 1/xy5FEJct8ovmVX3kN3uvS0BfgPk4UU4TR9NA1YcZ6ZP/zv6G/r/fYqG41m3xNigblcG
	 4O+h5SXfn414n6+lFVRHD41XlI0KNu6Q3flj3uDPBDQFy8SxPPVdDhJezlHPMBX2OhArW
	 YHY0wq7iUBt/s0tUy2pXA02IGUbfQy71yvS7Ki9Atg9L4984hofFQ33VkL4VvGM8cWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252350;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XwBwq5LjjTHC2seorUsdTJ7eWPADFqPIrg8E6ibvP5s=;
	b=Vu/1rpnWMO3NJKToWDzv5rroTgnSv/gIyR5LupKjump6scg9QXGHcvVmbrq7wLg6rub6
	 26BenKNalESsFCzQ00EH2j02gJAc3j3yWQ30m1Q33tKXUgnxd6pf3F4LLjlISpiCVBnMb
	 O+BW4pbXVYT9Taj9seowd4FpysYk+hvD6EoJwECrwnfkZP/iLvE3FtZ0fOFJwEOzAW0DL
	 DI1AVhzsPqQhqOF5Sak8K+oI26l2cWViLXkr+wgBETZi21dSiQtPgJxMiAQ4ZK2xuKfxw
	 l1u9wUpcCRjtHHE4o8YHoPiZh9DhNJ3AViKv8JLfKSdCujpkrRlLeW7eusq5CIluMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1116606A332
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 22:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1116606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-6f8edf0c859so441881eaf.0
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 14:59:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252349; x=1796857149;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XwBwq5LjjTHC2seorUsdTJ7eWPADFqPIrg8E6ibvP5s=;
        b=sstsWOofwLGe20NfaO07Nwg4cUj7KlNYxhHxjhUDd/iStTtfBTXZqI7dPnk56pJMMM
         ntiEeqp0OIJNWDnRwbnv616jXxneMuMDj13DmH7TXjzbmFVu7bAzIrHkFpnmGgIfAFB8
         v9/8WoRB80+33l90WM/G2nZtW8W2Q2mKeVRKZsnrEDTHspOI2izQX4OVxGE+tVPs/Xu3
         PRIvLf5jtp1pkbVrR0t5bRqXvXfMo0Wp7iAn+lJU64LszpV3uLEGzXSlRugJsoBtIGKO
         UBenjguchmXZ/Tew9tDuEMj9rM9vtNapQziCJvrg+Ha+cQy0O1rIYNn7VvhOQ+JDlgYB
         mQJw==
X-Gm-Message-State: APuU4Z8QtTcegiUGgj1k7CNlvfRzmKvHi1IGe0ij5XoUrj27wwjBIr5I
	lwrGxCSGHGtVoGe4OeJFzv2YDyHo7v2Rch74p2kWnRQWUCmfN+rDzOy8EUUYIYA2Moj47+sZOj5
	lUisAIEiWYxxv/KDZY+zDX9HMC47qYzLWXiS+KRG6JqhBbp617tQtyhFXqfM=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f09:b0:71a:d0d1:184c with SMTP id
 006d021491bc7-71bdf4e3f02mr246613eaf.4.1796252348849; Wed, 02 Dec 2026
 14:59:08 -0800 (PST)
Date: Wed, 02 Dec 2026 14:59:08 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b10a2bc.8e3793c5.1bab8b.1370.GAE@google.com>
Subject: [moderation/CI] Re: xarray: fix index jumping backwards in xas_find_marked()
From: syzbot ci <syzbot+ci5d1d047a62c7b434@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] xarray: fix index jumping backwards in xas_find_marked()
https://lore.kernel.org/all/20261126190847.3064508-1-heyheyco@gmail.com
* [PATCH v2] xarray: fix index jumping backwards in xas_find_marked()

and found the following issue:
UBSAN: shift-out-of-bounds in xa_find

Full report is available here:
https://ci.syzbot.org/series/c1effee3-f992-4c4c-a1f3-63e64e1fa823

***

UBSAN: shift-out-of-bounds in xa_find

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      7903e5d4dcaa83ff649ac1573619e7dc35c84116
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5a93f427-8e6a-4190-863a-de5526fa8d7c/config

------------[ cut here ]------------
UBSAN: shift-out-of-bounds in lib/xarray.c:1530:20
shift exponent 60 is too large for 32-bit type 'unsigned int'
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 ubsan_epilogue+0xa/0x30
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace ]---
Kernel panic - not syncing: UBSAN: panic_on_warn set ...
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 vpanic+0x26f/0x710
 panic+0xc5/0xd0
 check_panic_on_warn+0x89/0xb0
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
Kernel Offset: disabled
Rebooting in 86400 seconds..


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org heyheyco@gmail.com krystianmkaniewski@gmail.com linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org linux-mm@kvack.org willy@infradead.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

