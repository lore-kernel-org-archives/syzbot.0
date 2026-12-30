Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641692;
	b=PndtcPh3cgoIOII9SMUuRn7lAAzKet9c/DGHX4s5M+kubo8pERCnYNo9d3OeI2cJKdtw
	 OvKuz24BeYAYPJCCwQ86WB4Qa5pXqWKlJwt5I3qvTEZKpLaKeINrIzQFD7dsG3y8KaDGS
	 N2nSbf+t0jj5cXuViBad4GkRT0QI9VM/Z8N/1wqShRxK30Af7L6nOWjWIHk2WTqHaczSZ
	 UaGMx0m819bexrruVtrAvkYfEnoAKxcsTQn2SZz/BGCREbcbuVRbol0UUORPc/clggg2O
	 DHfDWza7O3i9x0SO8QJZOpFURtoT0h3Ri52sPuSK9AtfkQzeJyoPkNoKjROb2rDw9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641692;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PzPOiHnTIroCxBLwAH2lP6UR2pQhtyNPykxl3l9KEGk=;
	b=tAHAhwxJQmVKgyeWTvAo2MF1vC2B+8ityd8en55nz+KJWVfnUdqEsYeIjubinIwfvWc3
	 5KYJTwNLKpUlPTM303MJ9drIVqfifqraXpd+Q2aNgKRlsXGCwe0OUTH6PYjQYovFGrVSZ
	 OZTiUUsM4Q4maU49i+1bqJBKyqGIcY2RQm955R3a4FdxXaX4HNTFAmB1iYH8JQrry1KXF
	 D2IrP6l8gESbc3huM5MNHxogNmFHiwsejHqxQQJwunhMEsoyh8Z9Dud9Ahvh59r0lHlBe
	 wJInZyqPwB+FbNratEy2sveUl33r7aE17Lq8xdikXECShuFeBaACeyeR/+zfp/K2J5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F63606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 14:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-868699a6158so2516720a34.3
        for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 06:41:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641691; x=1799246491;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PzPOiHnTIroCxBLwAH2lP6UR2pQhtyNPykxl3l9KEGk=;
        b=mOaTX7xupyTw/6IbBIgBylYwu5RcYpFOJ1gbbx4cIzyLEOfqEqtTGC6+nkD6oMRdBH
         4BbLyhUAX5FN3MVsb+rHYlP2A0/Fib7+P6191C79GQ33D9u6N7NakK/03vkGZS3xilyR
         Cc3s2NKF4p1MGk3zYcsGCbqpfRYEgXMGHdb3J/KZufrW1JTZIewimfD06GfEi/Qy0L8h
         obvEszaFKdduwlZ2U1eUuOkqBANVl9zcAetPtH5DkZN83cySGz120z4uNA12oNQEguTQ
         cvay/3t5lpJ4BagYemh9clIxzpoQiq238AOYeNZHU2IBBhToWHGy+xbxo91XAG8lZ7r9
         izEg==
X-Gm-Message-State: AB4q+uFLuMoN9izMYmucGjrUA1EOLyURMe5e3H3JPFTmyNIsCHjxp+tK
	mh1hLKkAT+ieFn4wcru6M/u5fmfV/tM9YAzUfzJ7ABi0xPhZcOWrSKG/aIeVFBtMYqhuSAYHq94
	m0mOobzQ7WhMN00l2vU3F6LFy9W2p3Ps4XjjsM11fhJI4GnCPuv3nPxdpZ0k=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a25:b0:595:972d:4f3 with SMTP id
 5614622812f47-595972d0c92mr5646771b6e.1.1798641690797; Wed, 30 Dec 2026
 06:41:30 -0800 (PST)
Date: Wed, 30 Dec 2026 06:41:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35181a.be6d0952.1f44bd.002b.GAE@google.com>
Subject: [moderation/CI] Re: quota: fix dquot lookup and acquisition against freezing
From: syzbot ci <syzbot+ci2934f5e9ad74ffdc@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v4] quota: fix dquot lookup and acquisition against freezing
https://lore.kernel.org/all/20261223115636.275396-1-yebin@huaweicloud.com
* [PATCH v4 01/12] quota: pass read-only flag to ->acquire_dquot()
* [PATCH v4 02/12] shmem: support read-only dquot lookup
* [PATCH v4 03/12] ext4: use read-only dquot lookup in ext4_statfs_project(=
)
* [PATCH v4 04/12] f2fs: use read-only dquot lookup in f2fs_statfs_project(=
)
* [PATCH v4 05/12] f2fs: protect dquot acquisition against freezing
* [PATCH v4 06/12] quota: serialize dq_dqb initialization in qtree_read_dqu=
ot()
* [PATCH v4 07/12] ocfs2: support read-only dquot lookup in ->acquire_dquot=
()
* [PATCH v4 08/12] jfs: protect dquot acquisition against freezing
* [PATCH v4 09/12] ext2: protect dquot acquisition against freezing
* [PATCH v4 10/12] quota: use read-only dquot lookup for quota queries
* [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
* [PATCH v4 12/12] ext4: protect ext4_acquire_dquot against freezing

and found the following issue:
possible deadlock in jbd2_log_wait_commit

Full report is available here:
https://ci.syzbot.org/series/326f28fa-0a33-4d4f-a4ff-646f89fb3fda

***

possible deadlock in jbd2_log_wait_commit

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm=
.git
base:      1d13ac1521613f14596217d28de93389b3cd2924
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/858c866c-95f8-4bdb-8439-9866d36ec28=
a/config
AI triage: https://ci.syzbot.org/findings/e001e07a-026f-4120-800d-c723ae77d=
8f7/triage_trajectory

loop5: detected capacity change from 0 to 4096
EXT4-fs warning (device sda1): verify_group_input:180: Cannot read last blo=
ck (266218)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.5.3996/6913 is trying to acquire lock:
ffff88810f858950 (jbd2_handle){++++}-{0:0}, at: jbd2_log_wait_commit+0x16c/=
0x4d0

but task is already holding lock:
ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_lock_u=
pdates+0x2cc/0x370

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #5 (&journal->j_barrier){+.+.}-{4:4}:
       __mutex_lock+0x197/0x15a0
       jbd2_journal_lock_updates+0x2cc/0x370
       __ocfs2_flush_truncate_log+0x2b3/0x1230
       ocfs2_flush_truncate_log+0x4f/0x70
       ocfs2_sync_fs+0x11c/0x340
       sync_filesystem+0x21c/0x280
       generic_shutdown_super+0x7a/0x2d0
       kill_block_super+0x44/0xa0
       deactivate_locked_super+0xbe/0x110
       cleanup_mnt+0x204/0x2a0
       task_work_run+0x1d9/0x260
       exit_to_user_mode_loop+0x204/0x770
       do_syscall_64+0x336/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE]){+.+.}-{4:4}:
       down_write+0x91/0x200
       ocfs2_xattr_set+0xc96/0x13f0
       __vfs_setxattr+0x507/0x560
       __vfs_setxattr_noperm+0x12a/0x660
       vfs_setxattr+0x151/0x370
       ovl_get_workdir+0xd29/0x1ac0
       ovl_fill_super+0x1a89/0x4d60
       get_tree_nodev+0xbe/0x150
       vfs_get_tree+0x92/0x2a0
       do_new_mount+0x319/0xc10
       __se_sys_mount+0x31d/0x420
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&ocfs2_quota_ip_alloc_sem_key){++++}-{4:4}:
       down_read+0x45/0x320
       ocfs2_lock_global_qf+0x260/0x400
       ocfs2_acquire_dquot+0x2ad/0xd80
       __dqget+0x7a9/0xcd0
       dquot_get_next_dqblk+0xb7/0x150
       quota_getnextquota+0x2d7/0x4e0
       __se_sys_quotactl+0x703/0x820
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&dquot->dq_lock){+.+.}-{4:4}:
       __mutex_lock+0x197/0x15a0
       __dqget+0x706/0xcd0
       dquot_transfer+0x446/0x660
       ext4_setattr+0x8be/0x1550
       notify_change+0xd76/0x10a0
       chown_common+0x45e/0x6e0
       ksys_fchown+0xe9/0x160
       __x64_sys_fchown+0x7a/0x90
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&ei->xattr_sem){++++}-{4:4}:
       down_write+0x91/0x200
       ext4_xattr_set_handle+0x198/0x15f0
       ext4_xattr_set+0x257/0x340
       __vfs_setxattr+0x507/0x560
       __vfs_setxattr_noperm+0x12a/0x660
       vfs_setxattr+0x151/0x370
       file_setxattr+0x1d9/0x2b0
       __se_sys_fsetxattr+0x331/0x370
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (jbd2_handle){++++}-{0:0}:
       __lock_acquire+0x164c/0x2de0
       lock_acquire+0x115/0x350
       jbd2_log_wait_commit+0x182/0x4d0
       jbd2_journal_flush+0x224/0xd40
       ext4_ioctl_group_add+0x231/0x430
       ext4_ioctl+0x2286/0x4ba0
       __se_sys_ioctl+0xfc/0x170
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  jbd2_handle --> &ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE] --> &j=
ournal->j_barrier

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&journal->j_barrier);
                               lock(&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SY=
STEM_INODE]);
                               lock(&journal->j_barrier);
  lock(jbd2_handle);

 *** DEADLOCK ***

locks held by syz.5.3996/6913: 2, on CPU#0:
 #0: ffff88810f842478 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x60/0x250
 #1: ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370

stack backtrace:
CPU: 0 UID: 0 PID: 6913 Comm: syz.5.3996 Not tainted syzkaller #0 PREEMPT(f=
ull)=20
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16=
.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 print_circular_bug+0x2e2/0x300
 check_noncircular+0x12f/0x150
 __lock_acquire+0x164c/0x2de0
 lock_acquire+0x115/0x350
 jbd2_log_wait_commit+0x182/0x4d0
 jbd2_journal_flush+0x224/0xd40
 ext4_ioctl_group_add+0x231/0x430
 ext4_ioctl+0x2286/0x4ba0
 __se_sys_ioctl+0xfc/0x170
 do_syscall_64+0x171/0x540
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ff1af5a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 =
48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff f=
f 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ff1b0464028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007ff1af835fa0 RCX: 00007ff1af5a9c99
RDX: 0000200000000300 RSI: 0000000040286608 RDI: 0000000000000003
RBP: 00007ff1af63b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007ff1af836038 R14: 00007ff1af835fa0 R15: 00007ffed5d56418
 </TASK>
kcov: kcov_task_exit: t =3D ffff88810e3d9e40, kcov->t =3D ffff88810e3d9e40


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[adilger.kernel@dilger.ca akpm@linux-foundation.org baolin.wang@linux.aliba=
ba.com chao@kernel.org david@kernel.org hch@infradead.org heming.zhao@suse.=
com hughd@google.com jack@suse.cz jaegeuk@kernel.org jfs-discussion@lists.s=
ourceforge.net jlbec@evilplan.org joseph.qi@linux.alibaba.com linux-ext4@vg=
er.kernel.org linux-f2fs-devel@lists.sourceforge.net linux-fsdevel@vger.ker=
nel.org linux-mm@kvack.org mark@fasheh.com ocfs2-devel@lists.linux.dev ojas=
win@linux.ibm.com ritesh.list@gmail.com shaggy@kernel.org tytso@mit.edu vir=
o@zeniv.linux.org.uk yebin@huaweicloud.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

