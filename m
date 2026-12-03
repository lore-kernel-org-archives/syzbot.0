Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281039;
	b=q/vM98mZXdNlvjtVUVMIO0LW93zDHJPUQYL4ENfBevJfFPupr6xFLJ+rBDhbJh2QUhFp
	 2Cx7WBSyRd7otwOCJmX+UT1iyxPLXeONqruW+WbQ7Fpvb/1a0r6kXWQMEd9YY6sQlNUSW
	 f1vbRrTFYgMC4nz7ttRgF7IcYZaxdHV2rmPquXfbCX5xsPa6mdV07J2847A/iWehKKxC7
	 BexVhLhUISH5aqDVTqSZyCYF+RNGvKazL0zQItjWbKdZPyAdO7HNaacElaYWVOnUQPY6u
	 GCt2piCyNL4Rwz8OF4wX9YzKe3sHDqGbALt2TYvtG+bhGrln5+scyW5SeeVIMNCCGqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WhcAin4xgdiMhX7hg/VoSF8yXtzhSefEu28pNFCSu78=;
	b=mr0NvCV21hxYhfh1YIEXRpctE1KmiKgJMQ1zl+X2dZiPWNDa6UY2dR6llGHR/a9Un+7o
	 NtUt3UZ/yhrEhiCoVwNLVwaE1SxKpOtbk1ft8dZipRtTQ45WatUzcA6DBKgv3dfd109k0
	 kXdnQ8udDU6SNcb5KUymnGwCofYi2CH8BsfwV3Byz1xv/ZvYslkEfX1/drS8q5oevIZIZ
	 fupvNr002wW20lkEW36t67TlY7/4zDbNPj0uy7Zs9E8MpkQHkHwETe9hxiPsctdPz4/nD
	 kBusWikcUYm23T9LGXDSEPs5gQfVoPuUAmSy1Nd8CJDPc7bIKavxdcsXk3td4WbxW7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HFPBtyGP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A5C606A322
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 06:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HFPBtyGP
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-85a5455bd3cso7583119a34.3
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 22:57:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796281038; cv=none;
        d=google.com; s=arc-20260327;
        b=sQmkV0t1Fw11fYfEkmHmehuhtEGUOaKg8fORzfsI/CsQVcyxH2lHpYAyZbCQe5LVi+
         FsvSYm+Fdw+XfcCBetL3bqgzCqOanImtKL/WkK2XPJYKUCvx2TUzHxsjBzmQjfE/WYVl
         jZkXTvfNdL45HxvxxUTw3+Nwrf9Ve8m5TcrHtjHcqJAuMnqcRox+dETNGrGuBQezIyof
         6e1YZCqiqUdfkU/GhQ3LMDwe5anpIpamqGXfAn3eD8EJcurk3XMhkhexOdeJAk2WESOk
         orZSx961FUN7HLZJdQ5UnKmnCftwoIYy8ayUI0UdxNOOfs87Zxh6ory/QcG+DmAk1ua9
         LnEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WhcAin4xgdiMhX7hg/VoSF8yXtzhSefEu28pNFCSu78=;
        fh=tDolW1wuR4+P5znY+nwG1iH4/UKomBmhNd0cDXjzHn4=;
        b=TAhKVohe+HKeILFP41/wmjb1VZsStmU+FF414JaY1eRmDb650rRAyxwO3998xEDnH2
         qoGRgYDTEavBBkm06PFImpns2VDXzWOnPcCDjev4GqWp/BW7L3Blx3AfBmSfrC0Ul7ZU
         S/box17XDn2muF28bHsLoFvDq0VTofX5af+DnANJxT2F00er7KJ6e/VxjcBh3Q8uFYJU
         QctsyXWyXSgqiAa+naERHROJwBqoeaJXibcKKs2+R877/KnhGCJZ948xISxIcTzhMhsh
         SeifaBeSd8MgxZkqxP1DO6qiE3lONJBuc3fdE/B5jNo0BlDgNgjJDsAaptMimAXU1t2c
         GuZQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796281038; x=1796885838; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WhcAin4xgdiMhX7hg/VoSF8yXtzhSefEu28pNFCSu78=;
        b=HFPBtyGPpxDuuZdxasuYT+/h3yyub8PDuymXP3FrSgQjR8sdIKBuERfXNZcgXSzhVI
         TqME1OZaxLrf1/mcuQMAhCTzbsBItVrSozXyS+XCKoMLA7cbgrrNuydcMEnPGlz+99DL
         jYURrmPSMI5Di2VEwnE4e0BSlaf6+6mTdN223I8r2Fdu+hS5la2oSW18OnV366dEuCG3
         1Gho2MjDCcM7guiXhFzZf9a44ErjQpMQtFQbMrRS5+r+elRbzOxhgR6mR+zOUzGX4Jz7
         6jKenoqMhIXri5yom/mh3Yt4ABbtJr0UtqR4/Dg+s6nTqWlS6tPD75JaNh4f6KqFMLkf
         n5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281038; x=1796885838;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhcAin4xgdiMhX7hg/VoSF8yXtzhSefEu28pNFCSu78=;
        b=QvVKlcyMDSrR+7JBnz99uwt5bR9I9q43wfM46Ddksxmg6HACIqkWd5BjTLYBMZSaVU
         HegPVnlow/KMFTVm7ThVikWBh53W9eRzXo/qb2YJUO87Xsc22g2G1Dz6fhk8TtKBrGBy
         PNs/eeiCVtxV4z0eucXV6r85uEtX04Ykh4bM/K5HsxcD/9I1sXzUyoR1Mjko4Lg1qeJN
         9jRJ12PPfCDmYGhHHk9eqmyNunM87h0jTlAcd1aQnKeT3E9cnO5act5gjnJO/9fnG0C0
         vBHsL7/lgSr0qwBdwt5ICqkPc+9HZDLmZaC9bHRD5i2TK0PfmDwMeq4xOBLMtlk79bwA
         rTOg==
X-Forwarded-Encrypted: i=1; AL+hErE0UfXVf5Grl+XLibXyOFz925GoYdb+zPeJSsmEx37D8bWu3ux40cVv8TNqd8G7sbFmKmvJleY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/uH0As6pRkdiN6FhjV1mEO/0Qdyxj0VsK3DiBTYiwrT5z1fFAq
	mWFi8Ul00plzjmxLeg60dpRloafiygw8ymAkMHTdWgNCZPTXteifZYl0gH+ZZiMor8yTvZs1tBS
	Z9AxYg56mCt8ou2aXZugYUaqhTpZ8NgpgCoCdp40tXqUXeG2RtP3d4YFx
X-Gm-Gg: AZFdTZdijcJ2xDzL+vkvLJ2OeNEXPiasA7Vi/h0erTZQJ9iasOSal9ZkSF/3H9RHoRR
	gFHQL6QW9fkQP6zA4biXixha0rM2SDAcoIkzhhr78gEXGuvBCqUcVL0tfeXe5x7x861LzZfZh/k
	USHTCfmzCeL7Ja/6Cu9RNYHvKxhBRzSbyt/TOLxSUOJfE7hKPbOElFmJW1kYU0XybU/Qqy0qNjX
	LFNPPweI6ZJCtu/jT4zOBXdAaP0AHIRk2r5jdEfQW0yVaiiohut458xOHbLlRx5VKk5k1pQtu7I
	Ga2dC3Y5E8eE7vRvUSnIpbBw08uGVxlgoLe9jkiiZMp0r5RwgYoFUF+w44AQCWkYT6he8Z7TNAD
	R+nMCl1Y02CahtvCjBf9YayRWhJ0qGq0kpziu5oO3Kvdwxzabu0oOiGFvQnlIeVhtSId7MdPq1M
	AuApgmEwODRTCgUTYwSAeaAYm3NqOM15OBvUhj2dcVNpey9IA3HmeOAPycaLaY1S+XjxaexQ9VQ
	Nm5J4IsFQ==
X-Received: by 2002:a05:6820:f034:b0:71b:3fec:38a6 with SMTP id
 006d021491bc7-71b3fec4b36mr35202678eaf.12.1796281037077; Wed, 02 Dec 2026
 22:57:17 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b10e211.8744ccba.1c9cf9.00a5.GAE@google.com>
In-Reply-To: <6b10e211.8744ccba.1c9cf9.00a5.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 3 Dec 2026 07:57:05 +0100
X-Gm-Features: Aa3M54q_XVm-T5dovlgX13-GMop_E3DZTrxKVpxp-o--c1nsoj8H3Z-_F0N4ewg
Message-ID: <CANp29Y4VWgETPX6AEwpaydYwUFEPUxqCSN0=-fH8U-MV8xJaBw@mail.gmail.com>
Subject: Re: [moderation/CI] Re: fs/ntfs3: serialize size changes with mapping->invalidate_lock
To: syzbot ci <syzbot+ci23e64e319388c37b@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Thu, Dec 3, 2026 at 4:29=E2=80=AFAM syzbot ci
<syzbot+ci23e64e319388c37b@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] fs/ntfs3: serialize size changes with mapping->invalidate_lock
> https://lore.kernel.org/all/20261126-fix-krn-ntfs3-inline-read-v1-1-30d32=
e60a4f5@windriver.com
> * [PATCH] fs/ntfs3: serialize size changes with mapping->invalidate_lock
>
> and found the following issue:
> WARNING in pagecache_isize_extended
>
> Full report is available here:
> https://ci.syzbot.org/series/c16040ba-3e2a-4031-91a3-340e5cd61789
>
> ***
>
> WARNING in pagecache_isize_extended
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/fe45e83c-56f0-4dc1-8f7a-8ff7cc57d=
73a/config
> syz repro: https://ci.syzbot.org/findings/ca80e5b5-60f4-449e-97dc-a1df732=
fb72e/syz_repro
>
> ntfs3(loop0): Failed to load $Extend (-22).
> ntfs3(loop0): Failed to initialize $Extend.
> ------------[ cut here ]------------
> to > inode->i_size
> WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x42f/0x500 mm/tru=
ncate.c:902, CPU#1: syz.0.17/5880
> Modules linked in:
> CPU: 1 UID: 0 PID: 5880 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:pagecache_isize_extended+0x42f/0x500 mm/truncate.c:902
> Code: 5d 41 5e 41 5f 5d e9 20 77 fe ff e8 cb 15 b3 ff 48 83 c4 18 5b 41 5=
c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 b2 15 b3 ff 90 <0f> 0b 90 e9 64=
 fc ff ff 44 89 e1 80 e1 07 38 c1 0f 8c ff fb ff ff
> RSP: 0018:ffffc9000375fad0 EFLAGS: 00010293
> RAX: ffffffff82161b7e RBX: 000000000003f000 RCX: ffff8881605e5a00
> RDX: 0000000000000000 RSI: 000000000007e000 RDI: 000000000008fff5
> RBP: dffffc0000000000 R08: ffffc9000375fa67 R09: 1ffff920006ebf4c
> R10: dffffc0000000000 R11: fffff520006ebf4d R12: 000000000000000c
> R13: 000000000007e000 R14: 000000000008fff5 R15: ffff8881b8bab3c0
> FS:  00007fd5818c86c0(0000) GS:ffff8882a77fc000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000001b2de63fff CR3: 000000010d756000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  ntfs_setattr+0x357/0x660 fs/ntfs3/file.c:745
>  notify_change+0xbba/0xea0 fs/attr.c:556
>  do_truncate+0x1c2/0x250 fs/open.c:68
>  vfs_truncate+0x4b7/0x540 fs/open.c:118
>  ksys_truncate+0xf3/0x1c0 fs/open.c:142
>  __do_sys_truncate fs/open.c:154 [inline]
>  __se_sys_truncate fs/open.c:152 [inline]
>  __x64_sys_truncate+0x5b/0x70 fs/open.c:152
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fd5809a9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fd5818c8028 EFLAGS: 00000246 ORIG_RAX: 000000000000004c
> RAX: ffffffffffffffda RBX: 00007fd580c35fa0 RCX: 00007fd5809a9b59
> RDX: 0000000000000000 RSI: 000000000008fff5 RDI: 0000200000022400
> RBP: 00007fd580a3a18b R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fd580c36038 R14: 00007fd580c35fa0 R15: 00007fffd021e188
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
> [almaz.alexandrovich@paragon-software.com devnull@kernel.org linux-fsdeve=
l@vger.kernel.org linux-kernel@vger.kernel.org mostafa.amin@windriver.com n=
tfs3@lists.linux.dev stable@vger.kernel.org syzbot@syzkaller.appspotmail.co=
m]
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
-upstream-moderation/6b10e211.8744ccba.1c9cf9.00a5.GAE%40google.com.
