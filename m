Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719267;
	b=Mgqq0F47XFho/U9oF7l5psBKt0Kf1EesfFJRVTDW8UXV9GTu7DdGhvZVwhXCJpWWoOjo
	 fX4Z9d8vYSOmyZ5WPfjvHRPhOijQSQdofsRNKyaM7d3Bt5GFZKTkkKYL1d0okLu8VqHAY
	 zGdGmjxUo+nOURU9tRma5JeA1PtoVrPk1BsMf6+4+xMO9K8Rgw1qsDEMN/bRmZ35k8F/o
	 rh0u9Gt5CFwQ/Q1Jc5773tLjK9jKEtnTkMh2mVTVVhfm3mMVvVew4uRdGH+AQVP6i1KQm
	 rXjKqMPagGjAhHzer+DTHrkwfK0FJWUXbt1zj5yWAXwLDttgxT0kq67u5cMVTvUeqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719267;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=v0u8R5NXOumWlxlwhRRveIb4j8b6J4IA8e1XtT36Alw=;
	b=ryoVVWlHtgeZvF35nU9FcggjOGkSa7DvNcIXvnInYWb+9tN3s65FMlxVfmIeq4zqknFH
	 7w55qw4CrVIBF18KOaqNhPnW9FNS+5H5tswlWKdMTvLYMbV3fS3pSE+hroD6rrTHGgoQf
	 bSgbXD77dqgOMYp4Dqn8UJJ0+M49LeZyylw73Z1WcVi5MhMrCWBiK2R/0uq8EFO8l0+YN
	 rk6DYb/FjDQgc0Aslg6H6xou1Tfn0mVcou9MJh3YH9fLTOZ3X947NjEE2QB54egXG3kkL
	 PcOFEwR/+DB7Asew11/ixaGYTMAoHP+xEKW4OLscxRGG2cuhXwjUXt+AenEcbdUG8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABEA606A32F
	for <syzbot@lists.linux.dev>; Sat, 19 Dec 2026 22:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABEA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso891329eaf.1
        for <syzbot@lists.linux.dev>; Sat, 19 Dec 2026 14:27:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719266; x=1798324066;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v0u8R5NXOumWlxlwhRRveIb4j8b6J4IA8e1XtT36Alw=;
        b=kCANXrSdVxGjY3IbrV5haWsjmkn7tVmIo/VQEhoK7+9wHXjTPs+bpdRRbNhm5Ms553
         1jwANuHAdxtHk6CdGxLQF0zx3h0xw6L27DNyJ6aJaVf/IJRVkeDGuNJLRDICjd7m+ZiE
         HiYbb9UybqQuuufdxVVPX8ovCPSvXaVZ0pk+E33IFILYmW81QuynmQrZv2gZRq3/Cc8F
         sKDRqAZygBqccF16O3k5ETzerWe/QpqRxbVrliov24E5e1o6s5dFMBQGQJC0pjvvAEtA
         9LBNTYgpz97MirSJOV5upzcVBgGnYhk2ltPbWFkaoahec9F3cMNuabzN7DZMMgRMRAmv
         RQNw==
X-Forwarded-Encrypted: i=1; AL+hErGqn4YVAXqayCCeEJFg+PHSRYNw4AwrBwW0kFtlgMJHzJjQCz2bRp/WyUZH9X4XmUin0HnpyMg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDgjtDktvQdIpSXV3SRaNGTG6Qmfj+E7utUaOYmcYpEssO/ItK
	QR5iK9yNpNwfmaEaGpjqvXQcDZngolfjAChBgHu1ldu6CO/caUHK4CHlIVW4wojz8h6za0f8MYQ
	c4AglIL+p3qbF1mZVvFW3x6Yao/nEOMw6gJREb09LBZmqn56RUJJ0oHNRbbM=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:162a:b0:721:6505:26dd with SMTP id
 006d021491bc7-72ee1d4b585mr1703919eaf.75.1797719265784; Sat, 19 Dec 2026
 14:27:45 -0800 (PST)
Date: Sat, 19 Dec 2026 14:27:45 -0800
In-Reply-To: <6ae67a19.6552420f.2a0efc.001e.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2704e1.32eedea3.a494a.0002.GAE@google.com>
Subject: Re: [syzbot] [block?] possible deadlock in wbt_init_enable_default
From: syzbot <syzbot+e2e1def00b1be94f0a22@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ming.lei@redhat.com, syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    015013480955 Merge tag 'riscv-for-linus-7.4-rc8' of git://..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12ccfb73580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=abbfde96b0c1bdc5
dashboard link: https://syzkaller.appspot.com/bug?extid=e2e1def00b1be94f0a22
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16fe664b580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11fe664b580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-01501348.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/17813d01e0fe/vmlinux-01501348.xz
kernel image: https://storage.googleapis.com/syzbot-assets/2b787c6fc939/bzImage-01501348.xz

The issue was bisected by AI to:

commit 6f491a8d4b92d1a840fd9209cba783c84437d0b7
Author: Ming Lei <ming.lei@redhat.com>
Date:   Wed Nov 27 13:51:28 2024 +0000

    block: track disk DEAD state automatically for modeling queue freeze lockdep

reasoning:      https://syzkaller.appspot.com/ai_job?id=82d66a5a-e099-47cc-8ecb-fc6839973677

AI-generated root cause summary:
A race between disk registration in dm_setup_md_queue() and concurrent device
removal (dm_destroy() -> blk_mark_disk_dead()) causes the queue freeze lockdep
state tracking in block/blk-mq.c and block/blk.h to become inconsistent.
Although rq_qos_add() freezes and subsequently unfreezes the queue during
wbt_init_enable_default(), blk_unfreeze_release_lock() skips releasing
q->io_lockdep_map because the disk was concurrently marked dead/dying. When
wbt_init_enable_default() immediately proceeds to acquire q->debugfs_mutex,
lockdep detects an apparent circular locking dependency against the leaked
lockdep map. In production kernels without CONFIG_LOCKDEP, the queue is properly
unfrozen and no deadlock or memory corruption occurs.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=e2e1def00b1be94f0a22

AI patch candidate, your feedback is welcome:
block: fix race in queue freeze lockdep tracking
https://lore.kernel.org/all/26b8e0d5-ee3e-4c15-8a1b-0e76ccecc501@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e2e1def00b1be94f0a22@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 6f491a8d4b92 ("block: track disk DEAD state automatically for modeling queue freeze lockdep")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.1.521/8161 is trying to acquire lock:
ffff888028426f18 (&q->debugfs_mutex){+.+.}-{4:4}, at: blk_debugfs_lock_nomemsave block/blk.h:816 [inline]
ffff888028426f18 (&q->debugfs_mutex){+.+.}-{4:4}, at: blk_debugfs_lock block/blk.h:830 [inline]
ffff888028426f18 (&q->debugfs_mutex){+.+.}-{4:4}, at: wbt_init_enable_default+0xf6/0x170 block/blk-wbt.c:794

but task is already holding lock:
ffff8880284266d0 (&q->q_usage_counter(io)#565){++++}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x15/0x20 block/blk-mq.c:206

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #3 (&q->q_usage_counter(io)#565){++++}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       blk_alloc_queue+0x610/0x790 block/blk-core.c:503
       __blk_alloc_disk+0xa0/0x170 block/genhd.c:1527
       alloc_dev drivers/md/dm.c:2354 [inline]
       dm_create+0x5e8/0x1530 drivers/md/dm.c:2568
       dev_create+0x121/0x2a0 drivers/md/dm-ioctl.c:977
       ctl_ioctl+0x4d2/0xcc0 drivers/md/dm-ioctl.c:2221
       dm_ctl_ioctl drivers/md/dm-ioctl.c:2243 [inline]
       dm_compat_ctl_ioctl+0x23/0x30 drivers/md/dm-ioctl.c:2249
       __do_compat_sys_ioctl fs/ioctl.c:696 [inline]
       __se_compat_sys_ioctl fs/ioctl.c:639 [inline]
       __ia32_compat_sys_ioctl+0x2cf/0x360 fs/ioctl.c:639
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

-> #2 (fs_reclaim){+.+.}-{0:0}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
       fs_reclaim_acquire+0xc4/0x100 mm/page_alloc.c:4402
       might_alloc include/linux/sched/mm.h:316 [inline]
       slab_pre_alloc_hook mm/slub.c:4673 [inline]
       slab_alloc_node mm/slub.c:5011 [inline]
       kmem_cache_alloc_lru_noprof+0x5f/0x6a0 mm/slub.c:5066
       __d_alloc+0x34/0xad0 fs/dcache.c:1966
       d_alloc+0x4a/0x1e0 fs/dcache.c:2052
       lookup_one_qstr_excl+0x171/0x250 fs/namei.c:1817
       __start_dirop fs/namei.c:2937 [inline]
       start_dirop+0x59/0xb0 fs/namei.c:2959
       simple_start_creating+0xf9/0x110 fs/libfs.c:2281
       debugfs_start_creating.part.0+0x7b/0x150 fs/debugfs/inode.c:397
       debugfs_start_creating fs/debugfs/inode.c:371 [inline]
       debugfs_create_dir+0x6c/0x440 fs/debugfs/inode.c:575
       regulator_init+0x97/0x180 drivers/regulator/core.c:6787
       do_one_initcall+0x11c/0x6f0 init/main.c:1432
       do_initcall_level init/main.c:1494 [inline]
       do_initcalls init/main.c:1510 [inline]
       do_basic_setup init/main.c:1530 [inline]
       kernel_init_freeable+0x6ea/0x7b0 init/main.c:1745
       kernel_init+0x21/0x1e0 init/main.c:1635
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #1 (&sb->s_type->i_mutex_key#3/1){+.+.}-{4:4}:
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       down_write_nested+0x8f/0x1f0 kernel/locking/rwsem.c:1757
       inode_lock_nested include/linux/fs.h:1074 [inline]
       __start_dirop fs/namei.c:2935 [inline]
       start_dirop+0x4b/0xb0 fs/namei.c:2959
       simple_start_creating+0xf9/0x110 fs/libfs.c:2281
       debugfs_start_creating.part.0+0x7b/0x150 fs/debugfs/inode.c:397
       debugfs_start_creating fs/debugfs/inode.c:371 [inline]
       debugfs_create_dir+0x6c/0x440 fs/debugfs/inode.c:575
       blk_register_queue+0x199/0x640 block/blk-sysfs.c:968
       __add_disk+0x7dd/0xf10 block/genhd.c:531
       add_disk_fwnode+0x279/0x480 block/genhd.c:604
       add_disk include/linux/blkdev.h:799 [inline]
       brd_alloc.isra.0+0x5ab/0x820 drivers/block/brd.c:340
       brd_init+0x167/0x190 drivers/block/brd.c:420
       do_one_initcall+0x11c/0x6f0 init/main.c:1432
       do_initcall_level init/main.c:1494 [inline]
       do_initcalls init/main.c:1510 [inline]
       do_basic_setup init/main.c:1530 [inline]
       kernel_init_freeable+0x6ea/0x7b0 init/main.c:1745
       kernel_init+0x21/0x1e0 init/main.c:1635
       ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 (&q->debugfs_mutex){+.+.}-{4:4}:
       check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
       lock_acquire kernel/locking/lockdep.c:5942 [inline]
       lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
       blk_debugfs_lock_nomemsave block/blk.h:816 [inline]
       blk_debugfs_lock block/blk.h:830 [inline]
       wbt_init_enable_default+0xf6/0x170 block/blk-wbt.c:794
       blk_register_queue+0x4b8/0x640 block/blk-sysfs.c:995
       __add_disk+0x7dd/0xf10 block/genhd.c:531
       add_disk_fwnode+0x118/0x480 block/genhd.c:600
       add_disk include/linux/blkdev.h:799 [inline]
       dm_setup_md_queue+0x288/0x640 drivers/md/dm.c:2641
       table_load+0x4e8/0x7b0 drivers/md/dm-ioctl.c:1661
       ctl_ioctl+0x4d2/0xcc0 drivers/md/dm-ioctl.c:2221
       dm_ctl_ioctl drivers/md/dm-ioctl.c:2243 [inline]
       dm_compat_ctl_ioctl+0x23/0x30 drivers/md/dm-ioctl.c:2249
       __do_compat_sys_ioctl fs/ioctl.c:696 [inline]
       __se_compat_sys_ioctl fs/ioctl.c:639 [inline]
       __ia32_compat_sys_ioctl+0x2cf/0x360 fs/ioctl.c:639
       do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
       __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
       do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
       entry_SYSENTER_compat_after_hwframe+0x84/0x8e

other info that might help us debug this:

Chain exists of:
  &q->debugfs_mutex --> fs_reclaim --> &q->q_usage_counter(io)#565

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&q->q_usage_counter(io)#565);
                               lock(fs_reclaim);
                               lock(&q->q_usage_counter(io)#565);
  lock(&q->debugfs_mutex);

 *** DEADLOCK ***

locks held by syz.1.521/8161: 6, on CPU#0:
 #0: ffff8880152a2190 (&md->type_lock){+.+.}-{4:4}, at: table_load+0x22d/0x7b0 drivers/md/dm-ioctl.c:1644
 #1: ffff8880152a20e8 (&md->table_devices_lock){+.+.}-{4:4}, at: dm_setup_md_queue+0x25b/0x640 drivers/md/dm.c:2640
 #2: ffff8880151a5dc0 (&set->update_nr_hwq_lock){++++}-{4:4}, at: add_disk_fwnode+0x107/0x480 block/genhd.c:599
 #3: ffff888028426c80 (&q->sysfs_lock){+.+.}-{4:4}, at: blk_register_queue+0x10a/0x640 block/blk-sysfs.c:965
 #4: ffff8880284266d0 (&q->q_usage_counter(io)#565){++++}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x15/0x20 block/blk-mq.c:206
 #5: ffff888028426708 (&q->q_usage_counter(queue)#59){+.+.}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x15/0x20 block/blk-mq.c:206

stack backtrace:
CPU: 0 UID: 0 PID: 8161 Comm: syz.1.521 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
 check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
 check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
 lock_acquire kernel/locking/lockdep.c:5942 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
 blk_debugfs_lock_nomemsave block/blk.h:816 [inline]
 blk_debugfs_lock block/blk.h:830 [inline]
 wbt_init_enable_default+0xf6/0x170 block/blk-wbt.c:794
 blk_register_queue+0x4b8/0x640 block/blk-sysfs.c:995
 __add_disk+0x7dd/0xf10 block/genhd.c:531
 add_disk_fwnode+0x118/0x480 block/genhd.c:600
 add_disk include/linux/blkdev.h:799 [inline]
 dm_setup_md_queue+0x288/0x640 drivers/md/dm.c:2641
 table_load+0x4e8/0x7b0 drivers/md/dm-ioctl.c:1661
 ctl_ioctl+0x4d2/0xcc0 drivers/md/dm-ioctl.c:2221
 dm_ctl_ioctl drivers/md/dm-ioctl.c:2243 [inline]
 dm_compat_ctl_ioctl+0x23/0x30 drivers/md/dm-ioctl.c:2249
 __do_compat_sys_ioctl fs/ioctl.c:696 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:639 [inline]
 __ia32_compat_sys_ioctl+0x2cf/0x360 fs/ioctl.c:639
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf703efbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000f683550c EFLAGS: 00000292 ORIG_RAX: 0000000000000036
RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 00000000c138fd09
RDX: 0000000080000900 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000292 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
device-mapper: ioctl: device has been removed from the dev hash table.
----------------
Code disassembly (best guess):
   0:	d2 74 05 c1          	shlb   %cl,-0x3f(%rbp,%rax,1)
   4:	e8 0c 89 02 8b       	call   0x8b028915
   9:	5d                   	pop    %rbp
   a:	fc                   	cld
   b:	31 c0                	xor    %eax,%eax
   d:	c9                   	leave
   e:	c3                   	ret
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
  16:	90                   	nop
  17:	90                   	nop
  18:	90                   	nop
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	0f 1f 00             	nopl   (%rax)
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
* 2a:	5d                   	pop    %rbp <-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
  36:	00
  37:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8
