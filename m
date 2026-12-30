Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798641898;
	b=o1zoi32qal4/rhfMAb9wj9vI6i2dYJ0jS4z7wbamDEk0YqfmlXjprMrwF0C5meqvHXut
	 HXbTD7T88Rdu3yA7Fo0oqiAeWZpyAC4zrO2JNC+ocbi4mDtHmsFavicXuh4sV6CQaYvk/
	 IQuTL0X5tobXwORm7cKlFlR/ZcXt6Awi+vHgdeWmV+j22QMzg9wg9nNbGooQQW9vRF0YK
	 Zq3cXufpdkr3MMrZoho9N50PLzd/dJNY5SjBghdd0pD8h8sPXY8lH71nk9HI4YI/CyvIj
	 Wd5mwcBzrVIMSxT0jP9FkVXsb1saDlIB00fal+6lUdzzQKrm2JFZkXLQGgwuQdCOXig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LIWcDRl7HmFOISk1KksFfaoKLSIY9mVNVN6e5ox3XHc=;
	b=1EUcvVzoMnsmFs3s5iACliyyLQUiMFhfyOIAgunlOCLauCayyEfYHkJTYQkMy1qJyuOE
	 wmTDg0GoCKR5mNGN6ZUVJD17CLCT2zbo0j9nvl+435LTsW0jggsg0y646lZFV/Jj2JGSu
	 UOgwrbU9gtVJPgH9BIK6tu7Y1mGy+u7nf7UOUtrS0BOF33QMT5AoOl32BT71xOBlMvnG1
	 TdKHCv2SYLG7pPD8xqcJreSByJfY7mehCTp5HxcygUkZpKXjCh9OUshzZfJ0rxCyxNEHX
	 fW6SU4bApseWe8lG92G6bUXNpg5Ljc67Hns7HqcWMv9cUpMQzn70GfJNVnvMIiQi/jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QgLTy4yQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35701606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 14:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35701606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QgLTy4yQ
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4c5d8c7f326so2786785b6e.1
        for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 06:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798641897; cv=none;
        d=google.com; s=arc-20260327;
        b=pgSDTjtQ8YHJmznYzLnEiSoFuKVecYX51fT140rVCH9NSKnRVQSNCWgIWvO4LWZh+l
         iiVkkF6uImBWb70xwTKOurZ4dcAuHlhhJZkvIraFx0A4uoyrgLJ8wXh9HLSJdM3wBaU3
         BsEa5/lL+vJMunKCZXf1LpJIIsYLAMBjayG/bftHCR8O4XikFocszqp8pusAhAmly4sk
         Xae1CfMzUjelQBh/nSpXg1v6TwigAG6tSa7szHUewOBN8jcbPpIo7mKnrsEjvsfwcZA+
         Cedu0ntHjgGkU5G5Oz3fG3P9+n5agLlDGw/OLtLb+FlA2uWXLtdmggIqL1+oeWhwk5Wf
         LCqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LIWcDRl7HmFOISk1KksFfaoKLSIY9mVNVN6e5ox3XHc=;
        fh=wG0x2f//AauBam1dtJLPYrmLXIRwImY9yoBnBU9dL2g=;
        b=CjMgKq8w9p/X6qeUvTlOOtJFcINUsu4jOgb3/I7B6XIReeZduAsx5pwdwCBpHAufNN
         poQnXtos5HQZ0WEZKp07GQoDqaWcz71WeY897coAkxhpf63cV5RuVaPWF+RMteRKtgMX
         iPYiWLk9k/1pl2qlxpD67JOXNLDR6FLr/ULdgfnF9l3VK2hzb6wpckZap2y+kUPL7EGZ
         ZOg++i+JGG0JS0/Ak7d7cmyvqg4XfKGNFZ3Uen6Su5PTuWMa/BZs75SH6xj8xS7njIY+
         64nfpuDVKjsJJsqYFPmwst72ofpCbOo2HYcwsstZTDjIWtEULYsDHwSjqvg94SCXDghR
         U0UQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798641897; x=1799246697; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LIWcDRl7HmFOISk1KksFfaoKLSIY9mVNVN6e5ox3XHc=;
        b=QgLTy4yQhaZ/3DkqwO+VVxh/OU94M2SYVH7Xi6KmC4YttBZsfv6FXkDk7oioL+KeXL
         qwAEfBW1Pus3xDHMhsDDh4JCkUd/VjfZ2W3PYp9/+nzqFRD2q1yNAascswqApRPYTOIP
         XSKayqmY5CNTpuEvsY7v04BypSQ+cca1h3PZrjiNMfj9Dg70dL+xBD3NlUuhRKTPo+ZY
         k0H7EQmpsFI/MkYRUQCdMbBtLf6+AF7EdK++RcTs3NlxZYJWP28nkdnephn1xvpcKWmD
         9R1Boj6JxWpQU3pJTSkRd4vFrlA7m3ighfN9/jsM7N7Y1DrntKyyq8jGYZs1NeMyiNR1
         0n6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641897; x=1799246697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIWcDRl7HmFOISk1KksFfaoKLSIY9mVNVN6e5ox3XHc=;
        b=T4xXQufrqSFole7WRAqQ33JEcSyylzJ6xDmcgALWUkbQNMbZebXza0upRigorWbmJ0
         l+iX0spCa7N5OT+Q6gaNuM6nY3qoH7yiQ7UaX30NKudPnVwu+T1YAD5wu6MhULcDjibY
         Xwoe9ZdMXlDFGzQbWODBtVg2NuKiPHrQ8FQuP3IyXEiM7UCSKCSEH7DI4NaMUCUMapv7
         kGpRes+8yeHfAOy4Qe+EexX4EaBTWb6U7MX1J4vSbaY5/6KR+UDqCelwBUZPLJjGf2RO
         URm76pN9BkBj9K6HpqT2hL2/bmK3PjftTftthMBilh6evUBYjm3Inh2EGjR8Jp2+4Y1l
         92Fg==
X-Forwarded-Encrypted: i=1; AL+hErFFL7h7WjlWD9MankOeQtoUJUlf8irF4+3mFLvdIJcSvYpNK9a9gAoED78IIdw5fmj7REBcxvs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHwUueBjWoFKU6ACdm58D8hjW3a25ue9oZK8TunwiYU8/6yxavP
	/HWaZB8WuABlcI3V1Dx7Av5qwunZnLnHJeEhT3KwrBg7METO26i9ld4aJv3t36O8ELc/4AUpJ9F
	wghlt/JJNBmkJbnPb1/qh3iZmMbedVKezGH2wYn/yqpi25YIx2xUA5oBh
X-Gm-Gg: AZFdTZcfZCIB8hEJHjXxbnIz+4qRjbitps08vMjXxOsjaeylkCQCDlFoHH/0Rq3uRif
	60PggXjjrkKG0yVE8b696ijc91+fm5WvGBy7LWBXVdVByLwNJNGAgzp3LCnAsuLI9SfB291jXWt
	HQnM8wBzNbxmnkgOJMqJ6ZPfQ1PSSadR6Gg9wwvwSNLZm13mYY5VQAlD/DOFUrzjOM5yuXjpNs7
	RutKjUXPBAlBDnRTgooG9kcZRz/AJ2oWem/I42j3/ytgayiz28RRbypnK8VJRyuyFF/k6zI29L7
	GCtVmy93w73M1ep37DG2KsoVPGpcBJfLa3Tnj0YEOOahxNkLlbfXdSLfaxk03g+cGEJjFB3hH53
	0Q5vuB+sej5YugdjvINxdNa8oS2ucIq8Db//9NSvbHaJzp/1HHDr+qGkm3hR253WDXJlZt8c35X
	BaNp/npdALgJ9VWjBgzyxN8Vs80usD71sxdM0MJRM0Wq7O20xb/zSjHvd8rUXAzC6FR5eLFKd7d
	9b1F50eTEPa5jFFGWbWigpnu/TdRA==
X-Received: by 2002:a05:6808:318d:b0:571:7f0f:924f with SMTP id
 5614622812f47-5899e7bd511mr21967635b6e.63.1798641896483; Wed, 30 Dec 2026
 06:44:56 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b35181a.be6d0952.1f44bd.002b.GAE@google.com>
In-Reply-To: <6b35181a.be6d0952.1f44bd.002b.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 30 Dec 2026 15:44:43 +0100
X-Gm-Features: Aa3M54qAUehBU6N5WPEIVNEoqteEjY0Ssgc-OQMVpQNs8wpL1_h8To4KH30Gk7k
Message-ID: <CANp29Y73SDzVpqkbGFXMNTHsD+d3Po1TZXZW9s_iM-cBk2v6zg@mail.gmail.com>
Subject: Re: [moderation/CI] Re: quota: fix dquot lookup and acquisition
 against freezing
To: syzbot ci <syzbot+ci2934f5e9ad74ffdc@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Wed, Dec 30, 2026 at 3:41=E2=80=AFPM syzbot ci
<syzbot+ci2934f5e9ad74ffdc@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v4] quota: fix dquot lookup and acquisition against freezing
> https://lore.kernel.org/all/20261223115636.275396-1-yebin@huaweicloud.com
> * [PATCH v4 01/12] quota: pass read-only flag to ->acquire_dquot()
> * [PATCH v4 02/12] shmem: support read-only dquot lookup
> * [PATCH v4 03/12] ext4: use read-only dquot lookup in ext4_statfs_projec=
t()
> * [PATCH v4 04/12] f2fs: use read-only dquot lookup in f2fs_statfs_projec=
t()
> * [PATCH v4 05/12] f2fs: protect dquot acquisition against freezing
> * [PATCH v4 06/12] quota: serialize dq_dqb initialization in qtree_read_d=
quot()
> * [PATCH v4 07/12] ocfs2: support read-only dquot lookup in ->acquire_dqu=
ot()
> * [PATCH v4 08/12] jfs: protect dquot acquisition against freezing
> * [PATCH v4 09/12] ext2: protect dquot acquisition against freezing
> * [PATCH v4 10/12] quota: use read-only dquot lookup for quota queries
> * [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
> * [PATCH v4 12/12] ext4: protect ext4_acquire_dquot against freezing
>
> and found the following issue:
> possible deadlock in jbd2_log_wait_commit
>
> Full report is available here:
> https://ci.syzbot.org/series/326f28fa-0a33-4d4f-a4ff-646f89fb3fda
>
> ***
>
> possible deadlock in jbd2_log_wait_commit
>
> tree:      mm-new
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/=
mm.git
> base:      1d13ac1521613f14596217d28de93389b3cd2924
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/858c866c-95f8-4bdb-8439-9866d36ec=
28a/config
> AI triage: https://ci.syzbot.org/findings/e001e07a-026f-4120-800d-c723ae7=
7d8f7/triage_trajectory
>
> loop5: detected capacity change from 0 to 4096
> EXT4-fs warning (device sda1): verify_group_input:180: Cannot read last b=
lock (266218)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> WARNING: possible circular locking dependency detected
> syzkaller #0 Not tainted
> ------------------------------------------------------
> syz.5.3996/6913 is trying to acquire lock:
> ffff88810f858950 (jbd2_handle){++++}-{0:0}, at: jbd2_log_wait_commit+0x16=
c/0x4d0
>
> but task is already holding lock:
> ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_lock=
_updates+0x2cc/0x370
>
> which lock already depends on the new lock.
>
>
> the existing dependency chain (in reverse order) is:
>
> -> #5 (&journal->j_barrier){+.+.}-{4:4}:
>        __mutex_lock+0x197/0x15a0
>        jbd2_journal_lock_updates+0x2cc/0x370
>        __ocfs2_flush_truncate_log+0x2b3/0x1230
>        ocfs2_flush_truncate_log+0x4f/0x70
>        ocfs2_sync_fs+0x11c/0x340
>        sync_filesystem+0x21c/0x280
>        generic_shutdown_super+0x7a/0x2d0
>        kill_block_super+0x44/0xa0
>        deactivate_locked_super+0xbe/0x110
>        cleanup_mnt+0x204/0x2a0
>        task_work_run+0x1d9/0x260
>        exit_to_user_mode_loop+0x204/0x770
>        do_syscall_64+0x336/0x540
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #4 (&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE]){+.+.}-{4:4}:
>        down_write+0x91/0x200
>        ocfs2_xattr_set+0xc96/0x13f0
>        __vfs_setxattr+0x507/0x560
>        __vfs_setxattr_noperm+0x12a/0x660
>        vfs_setxattr+0x151/0x370
>        ovl_get_workdir+0xd29/0x1ac0
>        ovl_fill_super+0x1a89/0x4d60
>        get_tree_nodev+0xbe/0x150
>        vfs_get_tree+0x92/0x2a0
>        do_new_mount+0x319/0xc10
>        __se_sys_mount+0x31d/0x420
>        do_syscall_64+0x171/0x540
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #3 (&ocfs2_quota_ip_alloc_sem_key){++++}-{4:4}:
>        down_read+0x45/0x320
>        ocfs2_lock_global_qf+0x260/0x400
>        ocfs2_acquire_dquot+0x2ad/0xd80
>        __dqget+0x7a9/0xcd0
>        dquot_get_next_dqblk+0xb7/0x150
>        quota_getnextquota+0x2d7/0x4e0
>        __se_sys_quotactl+0x703/0x820
>        do_syscall_64+0x171/0x540
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #2 (&dquot->dq_lock){+.+.}-{4:4}:
>        __mutex_lock+0x197/0x15a0
>        __dqget+0x706/0xcd0
>        dquot_transfer+0x446/0x660
>        ext4_setattr+0x8be/0x1550
>        notify_change+0xd76/0x10a0
>        chown_common+0x45e/0x6e0
>        ksys_fchown+0xe9/0x160
>        __x64_sys_fchown+0x7a/0x90
>        do_syscall_64+0x171/0x540
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #1 (&ei->xattr_sem){++++}-{4:4}:
>        down_write+0x91/0x200
>        ext4_xattr_set_handle+0x198/0x15f0
>        ext4_xattr_set+0x257/0x340
>        __vfs_setxattr+0x507/0x560
>        __vfs_setxattr_noperm+0x12a/0x660
>        vfs_setxattr+0x151/0x370
>        file_setxattr+0x1d9/0x2b0
>        __se_sys_fsetxattr+0x331/0x370
>        do_syscall_64+0x171/0x540
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #0 (jbd2_handle){++++}-{0:0}:
>        __lock_acquire+0x164c/0x2de0
>        lock_acquire+0x115/0x350
>        jbd2_log_wait_commit+0x182/0x4d0
>        jbd2_journal_flush+0x224/0xd40
>        ext4_ioctl_group_add+0x231/0x430
>        ext4_ioctl+0x2286/0x4ba0
>        __se_sys_ioctl+0xfc/0x170
>        do_syscall_64+0x171/0x540
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> other info that might help us debug this:
>
> Chain exists of:
>   jbd2_handle --> &ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE] --> =
&journal->j_barrier
>
>  Possible unsafe locking scenario:
>
>        CPU0                    CPU1
>        ----                    ----
>   lock(&journal->j_barrier);
>                                lock(&ocfs2_sysfile_lock_key[TRUNCATE_LOG_=
SYSTEM_INODE]);
>                                lock(&journal->j_barrier);
>   lock(jbd2_handle);
>
>  *** DEADLOCK ***
>
> locks held by syz.5.3996/6913: 2, on CPU#0:
>  #0: ffff88810f842478 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file=
+0x60/0x250
>  #1: ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal=
_lock_updates+0x2cc/0x370
>
> stack backtrace:
> CPU: 0 UID: 0 PID: 6913 Comm: syz.5.3996 Not tainted syzkaller #0 PREEMPT=
(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  print_circular_bug+0x2e2/0x300
>  check_noncircular+0x12f/0x150
>  __lock_acquire+0x164c/0x2de0
>  lock_acquire+0x115/0x350
>  jbd2_log_wait_commit+0x182/0x4d0
>  jbd2_journal_flush+0x224/0xd40
>  ext4_ioctl_group_add+0x231/0x430
>  ext4_ioctl+0x2286/0x4ba0
>  __se_sys_ioctl+0xfc/0x170
>  do_syscall_64+0x171/0x540
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7ff1af5a9c99
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007ff1b0464028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
> RAX: ffffffffffffffda RBX: 00007ff1af835fa0 RCX: 00007ff1af5a9c99
> RDX: 0000200000000300 RSI: 0000000040286608 RDI: 0000000000000003
> RBP: 00007ff1af63b203 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007ff1af836038 R14: 00007ff1af835fa0 R15: 00007ffed5d56418
>  </TASK>
> kcov: kcov_task_exit: t =3D ffff88810e3d9e40, kcov->t =3D ffff88810e3d9e4=
0
>
>
> ***
>
> If these findings have caused you to resend the series or submit a
> separate fix, please add the following tag to your commit message:
>   Tested-by: syzbot@syzkaller.appspotmail.com
>
> ---
> This report is generated by a bot. It may contain errors.
> syzbot ci engineers can be reached at syzkaller@googlegroups.com.
>
> The email will later be sent to:
> [adilger.kernel@dilger.ca akpm@linux-foundation.org baolin.wang@linux.ali=
baba.com chao@kernel.org david@kernel.org hch@infradead.org heming.zhao@sus=
e.com hughd@google.com jack@suse.cz jaegeuk@kernel.org jfs-discussion@lists=
.sourceforge.net jlbec@evilplan.org joseph.qi@linux.alibaba.com linux-ext4@=
vger.kernel.org linux-f2fs-devel@lists.sourceforge.net linux-fsdevel@vger.k=
ernel.org linux-mm@kvack.org mark@fasheh.com ocfs2-devel@lists.linux.dev oj=
aswin@linux.ibm.com ritesh.list@gmail.com shaggy@kernel.org tytso@mit.edu v=
iro@zeniv.linux.org.uk yebin@huaweicloud.com]
>
> If the report looks fine to you, reply with:
> #syz upstream
>
> If the report is a false positive, reply with
> #syz invalid
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/6b35181a.be6d0952.1f44bd.002b.GAE%40google.com.
