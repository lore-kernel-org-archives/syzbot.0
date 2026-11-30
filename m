Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048064;
	b=Yefz/rvnbZ8faKaZXN0Vsk6yzolP9ceixhV59qtL/RELzlm6LBxFipMDLxT8LmD7ght1
	 767aq/Acfuao3teqNm+CPYiPMT2NxUKudVdksf3jsXRzX7XwxKbn92ByVx7pIIPwYJa4v
	 gN3GIvHC7hxq2IdhBTUCK2rKOBGxPnciMFZkvpPNoWG64GtoOsQWWz9Fpd0xys3ZL1XJS
	 PhIiLGcKtcMPQFC7ZxFSmQFUkggbJ27jtKZqA18t/NIjBzLh+YV5/Els4VK+EC/L8VS6z
	 k5CYR27549kehhm1bh1mYCyP/PI+Ki9E6gi5d0MdhiyRxeBHPWatMjMoGxx3bjGez+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OfroGpR9lccxy1WvwpTj1bmbqxeV8f7D/KYTckESl0I=;
	b=X4/phkQHy9Rfa3MVDX5/2S3piEDTGqIdvFQGGpABlWQa0oDsVfVPeul7R49mtAcff52K
	 710pPzHeKgM0okC8TjqHYM5RMpY5hEJMg/uebvJ7JFj4alV5IXYUUgOSkjaHpTSXilbF3
	 GECv9NYKqs+S1D87EGlav9XrJ9s7bOMSrPH4GLviZT1pq/Yrb+P6vWfujzG3gqnWBNbnC
	 G9D72PDI9zs7dvHQXzD49BbJufFxcpfAIeIA+9VpQQhKv/dmQE2UtjEiIcSxgJbsdTKKc
	 jp/wamhkLLfY/ab7oviKCE9oFnI6NjSEa513NlUdhpaNvxkoVUe5MwA7cJl7N30arFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LqcrK/Pr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B69D606A327
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 14:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B69D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LqcrK/Pr
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67990a45e02so10648766d50.3
        for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 06:14:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796048063; cv=none;
        d=google.com; s=arc-20260327;
        b=R2JZSzffPrFSz6jYqZExEFhOMNvpqtO4Nlz6lLr6uxkQiGwqrujqRkBaXG0BRoXXHm
         g17K0BvzTulOk+96JhWjQ8Ywoi3LtUKS4Q0FZAiWcBHWJ/VyafZr4AxbaCpE1qwISg5W
         q/kv7DxZ9cCQ1QRJtlyrFtEi7qP9BTGx1YUsGWrI1RYZlC7RHjHQNXpPserYpH7WmD02
         pA4O7LXmHmB/Mg4BRRaOD55zwh8lh4PVugp+ibnqPci6yRCoaQA5EDrqaPxduEfhymZg
         jXtB/PtQUi8DlEk8+moHkdCOKtdzUWD/I2AJLErRe+teoJztY8SlvQif4Uft9GCsN0iw
         aIlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OfroGpR9lccxy1WvwpTj1bmbqxeV8f7D/KYTckESl0I=;
        fh=bLsS9TS866mC9mer92L55L0OBj7HBoom77dgXcLKTFk=;
        b=IN+C1SBM6yq+YL/xMaZY/3nA4RRCbmlPRuawo/Y7aHprDj/xM82WPacl5YFOUIHa5+
         ZTxN9Ouf3bHFK8q9PDk1nXAqUddttEv6lCIdRsOA9pm9oWZhC4e2hgmdoLVd5J0GlP/x
         nxpjxBwvKHbUrL0zd5QX2BSQSLIJmydEa4RM+ELYCc/zRh4iZgEQ26Aul9/mQs/REqqk
         mrI5ZL2SBouWXGp4Ow+WtnWtDlcnOW/llZTHlpvJPPlUNUdUs0lC421yvYjZMIi1gILj
         FORN3Ide3l7js9a2gJ6lp3jTUMwX/MSahf59/x+RolgWg8fKIVJfQZJQKcQxpFXaWklf
         S3tA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796048063; x=1796652863; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OfroGpR9lccxy1WvwpTj1bmbqxeV8f7D/KYTckESl0I=;
        b=LqcrK/PrHwJ8/YrweaA0S9JgRtzBnar5Od6Zo+z7PP2ZVAlAgUDbLQHUmP5Nkse+Ch
         kPb0RXug8Vy+++6M4cPpcZrc03i+wvzxmHndD3YEkQAegU0rSyHurWq4kTv4mkiZhGdN
         GbWW0F9PtUqQ6qH55cW1oeoz3q7/NGlmk8ZCiC+R6oVKcc0pFaEUtMLgDFezH/gWvuGx
         uLy+M7Z54EZ1ubpc1BGGLyM3y4WxFuH3sgRoD7DZERT9kd3QC6MBGeY8tbZaoHDFtHLo
         3alDFpjHqfseH+FrytqnMqo/R+b9Sff+nCscTIqira7pw1OyVm9rUFT8mi7uuTa6+Qjq
         HfVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048063; x=1796652863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfroGpR9lccxy1WvwpTj1bmbqxeV8f7D/KYTckESl0I=;
        b=W96lcspI0AaFhnuNJneXey0fkgIQWEiHpFNtheNrxp9ZMQjcVaRfBgrdlPdb5gRW9i
         x7Uj07c151fFmmYf0pXdKfagzYQfNOcJYemZUvSXRUck12I9tYC8Z4/Zk9gdQPb3mhye
         SK814FBSscBU86ypfbuyY6CphyIT222zEaGInr7V37ipTCt/jp+hVtLCVq1jkRnCk/0O
         JhN8Y+xq5RI9pjGx0Awpoo0EySt2a9o48Rc4p35Dl0k9yp8UxHT/moTBv42bV0mxlUlx
         O99Q6IWhY1gRtc34iBBqLMkTZt4jDCr2UlHgktKzFEzL51ydBIoNcLGXLPJClGzz48pY
         3YhA==
X-Forwarded-Encrypted: i=1; AL+hErHGucwoJCO/JhZDvu8If4OiZGSeHS5h43WKgZyaAhz85BOpWq16IByHUIrtQFx1onF1gI9qAT0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8nH+ytMvtWqo6EGpVpkSFWPc/QCefg3XaZtfk/3A3cDoRAXxO/
	dfk1DJlxoO/gKC8UIcstBkvFvAUn/ELGO2QngScP5GNOYnBQbxPoMFMmhItDq39aCVAdwcx/TQB
	1c5sBoi/2q1GiS+nHkwtUEEHNmAKrDdqS5U1FzL0p
X-Gm-Gg: AZFdTZeZVp6TVA8txygE+a0m0hWbRGSfhmXwFO7Y0P0TCLbgpHdfFeVVXA4wBTrWmHf
	u2y3Vvt1IZqPAytVZ98JLBM5TmhJtqakehGobFHhFVwOokt/tSa28vk5qw7BL0EJW5BjwiEB6ya
	sHFfFIjwIbs94zL0JZRq/gnBJ+FeWhSdTJzm04zIWSjWstOftRZInF2MDKxiSORvHNsDoH+y6cO
	tsMrXPBqwLKeFO6zwQWJDTgpOrAtdpTkwzaTXJUAu3XaNxTTyJpFtVWSZw5xALGMnDUkfnZ9yR0
	xx4M7BvEDeaTPmvoeUi/6jnJJ6IKEoEmZuYtSte6zs1Rr0Vy0LVREVcGkZ9dq6azIW4N3un7Njp
	eBXhtVod+Xc1dglzBA3CbYp0+JVfrsHqxPkr/kvBseRa/1XCUpVhR6a9JvjkFVDap0oNpSdjawD
	3r+cP56rh8FIPbvhpWS/y6bT0=
X-Received: by 2002:a05:690e:43c6:b0:677:d023:49e3 with SMTP id
 956f58d0204a3-67df4449529mr10541133d50.65.1796048062512; Mon, 30 Nov 2026
 06:14:22 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b0d8139.8ccee5ca.1045fd.02e7.GAE@google.com>
In-Reply-To: <6b0d8139.8ccee5ca.1045fd.02e7.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Mon, 30 Nov 2026 15:14:11 +0100
X-Gm-Features: Aa3M54pmA_0hiz0t9YyqbdfRo8lztsHF9wvYvTwak-lOufX3x1eh1_e8qW64_h4
Message-ID: <CAJWNTGwRcj1zvG2ryFJpYVSV1p8A+07coBUK+NyVjow5n7+opg@mail.gmail.com>
Subject: Re: [moderation/CI] Re: multiple-filesystems: prepare for changes to
 VFS locking
To: syzbot ci <syzbot+cie3e09100724a6c6e@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Mon, Nov 30, 2026 at 2:59=E2=80=AFPM syzbot ci
<syzbot+cie3e09100724a6c6e@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v3] multiple-filesystems: prepare for changes to VFS locking
> https://lore.kernel.org/all/20261125034543.4084039-1-neilb@ownmail.net
> * [PATCH v3 01/11] coda: don't d_drop() early.
> * [PATCH v3 02/11] hostfs: don't d_drop() before d_splice_alias() in host=
fs_mkdir()
> * [PATCH v3 03/11] afs: don't unhash/rehash dentries during unlink/rename
> * [PATCH v3 04/11] afs: use d_splice_alias() in afs_vnode_new_inode()
> * [PATCH v3 05/11] afs: use d_alloc_trylock in afs_sillyrename()
> * [PATCH v3 06/11] afs: use d_duplicate()
> * [PATCH v3 07/11] Revert "VFS: Add LOOKUP_SHARED flag."
> * [PATCH v3 08/11] VFS: use d_alloc_parallel() in lookup_one_qstr_excl().
> * [PATCH v3 09/11] VFS: drop parent lock across d_alloc_parallel() in d_a=
dd_ci()
> * [PATCH v3 10/11] procfs: drop parent lock for d_alloc_parallel() in ite=
rate_shared()
> * [PATCH v3 11/11] afs: lookup_atsys to drop and reclaim lock.
>
> and found the following issue:
> WARNING in __d_instantiate
>
> Full report is available here:
> https://ci.syzbot.org/series/40059ff9-f889-41eb-a302-2ab5cd7cd35d
>
> ***
>
> WARNING in __d_instantiate
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/1d6773c5-8ff3-4a0a-b3eb-badd244c6=
084/config
> syz repro: https://ci.syzbot.org/findings/f0199f29-199e-4349-9992-9ba3c3f=
1f339/syz_repro
>
> EXT4-fs (loop0): mounted filesystem 00000000-0000-0000-0000-000000000000 =
r/w with ordered data mode. Quota mode: journalled.
> fscrypt: AES-256-CBC-CTS using implementation "cts-cbc-aes-lib"
> ------------[ cut here ]------------
> d_in_lookup(dentry)
> WARNING: fs/dcache.c:2261 at __d_instantiate+0x3f4/0x700 fs/dcache.c:2261=
, CPU#0: syz.0.17/5910
> Modules linked in:
> CPU: 0 UID: 0 PID: 5910 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:__d_instantiate+0x3f4/0x700 fs/dcache.c:2261
> Code: 03 41 80 f6 01 41 0f b6 ce c1 e1 0d 09 c1 89 0b 48 83 c4 10 5b 41 5=
c 41 5d 41 5e 41 5f 5d e9 13 0b b2 09 cc e8 ed f8 6c ff 90 <0f> 0b 90 e9 7f=
 fd ff ff e8 df f8 6c ff 41 81 cc 00 00 01 00 e9 34
> RSP: 0018:ffffc90003ae7bc0 EFLAGS: 00010293
> RAX: ffffffff825c4293 RBX: ffff888118881a00 RCX: ffff88816df90000
> RDX: 0000000000000000 RSI: 0000000001000000 RDI: 0000000000000000
> RBP: 0000000001000000 R08: 0000000000000003 R09: 0000000000000004
> R10: dffffc0000000000 R11: fffff5200075cf70 R12: 0000000000100000
> R13: dffffc0000000000 R14: ffff88811e3341b0 R15: ffff88811e3341b4
> FS:  00007ffa59ce46c0(0000) GS:ffff88818bdec000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000000000000000 CR3: 0000000118096000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  d_instantiate_new+0x8c/0x270 fs/dcache.c:2319
>  ext4_mkdir+0x92a/0xce0 fs/ext4/namei.c:3048
>  vfs_mkdir+0x452/0x6d0 fs/namei.c:5443
>  filename_mkdirat+0x284/0x5b0 fs/namei.c:5476
>  __do_sys_mkdirat fs/namei.c:5497 [inline]
>  __se_sys_mkdirat+0x35/0x150 fs/namei.c:5494
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7ffa58da89c7
> Code: 00 66 90 48 89 f2 b9 00 01 00 00 48 89 fe bf 9c ff ff ff e9 db f7 f=
f ff 66 2e 0f 1f 84 00 00 00 00 00 90 b8 02 01 00 00 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007ffa59ce3e58 EFLAGS: 00000246 ORIG_RAX: 0000000000000102
> RAX: ffffffffffffffda RBX: 00007ffa59ce3ee0 RCX: 00007ffa58da89c7
> RDX: 00000000000001ff RSI: 0000200000003740 RDI: 00000000ffffff9c
> RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000200000003740
> R13: 00007ffa59ce3ea0 R14: 0000000000000000 R15: 0000000000000000
>  </TASK>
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
> [amir73il@gmail.com anton.ivanov@cambridgegreys.com brauner@kernel.org co=
da@cs.cmu.edu codalist@coda.cs.cmu.edu dhowells@redhat.com jack@suse.cz jah=
arkes@cs.cmu.edu jlayton@kernel.org johannes@sipsolutions.net linux-afs@lis=
ts.infradead.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org=
 linux-um@lists.infradead.org marc.dionne@auristor.com neilb@ownmail.net ri=
chard@nod.at viro@zeniv.linux.org.uk]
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
-upstream-moderation/6b0d8139.8ccee5ca.1045fd.02e7.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
