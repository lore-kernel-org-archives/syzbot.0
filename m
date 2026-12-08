Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726955;
	b=QVwxwQq+sgii1Qnm0Vm0p9QtDHW3syXKtebHvEruI+vlSWaNtdBkso6CuKxkGfQ3mk6m
	 wgYeeyeLn68ZPSYrXft3/UYA3qWnaNBbc4s3hLDSeb/zbbHW/EuPKClkV4W3B9ubkGoi/
	 o+QYw8E1aZJdrGSfyRdAcb1Ig+Y+Dy2nw/8oKQ1ZrhEnVcuZwvxX/aJ0mRwS4mmNB+cN5
	 EAeEJHHFEmFogESfTKW4jg0M11juApp0R6LZ1ONvNpYKlDZsB0tjAJ4GRkEGDbrcDDmzI
	 +VWGDA6NEq/Br6YZM8gEkaLhp9s9jFoifwguK5jSCb1peHt1IwurFsFCTjddckSGmqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vhmjoc9Jj/iJMWL3zz6lvcTfOm7AfsAW1OeMvWl694g=;
	b=Zh8+OTCGnMpx1I6MsnDhztdtyaE61XE62Au6wqJcFnoHB5FFSknjnmF1/QJ7O2FnAa6k
	 7rD/0cYKUCVoSibLL3vXRGubdAyS0fKhmKW3yvlchCz232lMsBXCeNbxEUnykQWhRMsdD
	 l+eg8bSrswIEMF7ROOAuaNwNKM96V4myEdHsPjvhoC8zTaoaCOTE/SJ/A3Oxu2sTuNbAd
	 sXDwhypndm/HYbOTLajpJYz8lVALeUE6VnnwMIp+SxLLkagTXREUI64Vt4FIuI1csgaF0
	 sEI2tXBNRYpivrpNusWx5aJe1ks0gu0bF6jM7kwfRuMVz0gl0vle1TiGXVdFjT3I5OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="R5mtVP/7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA71C606A31D
	for <syzbot@lists.linux.dev>; Tue,  8 Dec 2026 10:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA71C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R5mtVP/7
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e297d7a51so32302711cf.0
        for <syzbot@lists.linux.dev>; Tue, 08 Dec 2026 02:49:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726954; cv=none;
        d=google.com; s=arc-20260327;
        b=hQQ21DMM1YC8I3kBvoFPrBC8FR2InzWlYVbmIYPdSCIFpFl7tLOPEcT7KvUq6zE4Gi
         X/13E9fJphcTRNF+AAbCRRgVZ1r2UqNJPfY7XQ84zHnV0i6agjsJb39fneEldA//NB9U
         J6rf2zKRMHndxN2fBbs6G1DtuiyiNyYBKSR+QSK1ZNHfwBjZjppawIsClzc53FBUvZLi
         Z6dFtRNQRe165FLmDgZ9F9QAgr2qJkZPJn05s4LHbCkXsMrSvOibAVMRMI4HlOqdzFO8
         +uc3VUi/E5ir76SjNaGCrYvO4DlXrhr6IUXITj/yUSAufo0eErqlWh0wfXUs0q8SXcA0
         jU9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vhmjoc9Jj/iJMWL3zz6lvcTfOm7AfsAW1OeMvWl694g=;
        fh=s+lny3Pgz9JTrkbPYQf8lu23CVVzGTO2T0EDHD8z638=;
        b=sTnQ4SVLk4zFZrTkG4UlGvtWaffn1QPV13hXgtFljjJjTjfsdn1uls81tSOCddQruD
         hV2g1U/qVQXfrh/ja2izDkA22h1/6Xr/p3+yiZXYT2569mB2+BEaS6f1ieqOOWPbE+Pm
         dAfy4tRWu0T6w6YIPPjUMHOHBn+2t5yQMt9PRxkrBUW9qdv258PmpnSAqZFvmuZMzH2c
         VG5daguMNH4xtQVKMnXccnAGWiKBf1GD0F6Wa6JFixQxYadGFENoUpU3GHR84D1OtBr6
         afjge1Sa52Xw0z9zKVm9EpKjz0LXHTx5o6zkayE7NJiRL3dcUCdOxRro7zLB1aUNCLMD
         dyYA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796726954; x=1797331754; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vhmjoc9Jj/iJMWL3zz6lvcTfOm7AfsAW1OeMvWl694g=;
        b=R5mtVP/7ShEAHpq3xGao+RMIJxM63URzDn6lpq+IFXFWj+2J8366SpkcfHg9vAf1P9
         dRUBdVIGgdVwLOwi3g0c+Gokdnge0viF3t7mQ3rwyA2uADiA9ksdZX9n70ZOlC3nIkDl
         HVhLPzTSqQ+DansSzQihz0v6VL3XABsgGRMzn7zKBmDs+V5904I3Ns/zoPhysyZ3Lt+Y
         IudIPos+ZcyEd+HLxnSgEV19KO204BwkdmzCqCoDktFslbGns4aVxg4AMhsGVitUSKAW
         3ciGVtxXOkNc7Ki4Ywn4xwnD9dRUkELQ1MSNgfwwJDbSCfxZ0wQcig7xP9UyRP9x6RXv
         UW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726954; x=1797331754;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vhmjoc9Jj/iJMWL3zz6lvcTfOm7AfsAW1OeMvWl694g=;
        b=oYCu9oVz8r2j0gaH0GIWRjWVeYwowUN0dDsYOeqUYxJNXBTXfZ+o1xJL1yMsl0z/2S
         msJ6nuFl8Bql65lrKqc+aJghcPY2TYkMHl4kT+IDMUcsNr6CkrRiLJErCXXZUl18F8Tq
         7fw/BcNJlOGzB5lgGad2dB90NJgnyYwJ9wUdnLfC1czfMfs/WFInf34JyvO0Nf5rV+yJ
         zQomPYutXSX4GLFGqHvJz5kQLa642cA5u4gcyiSEsvHsZQNKGcMIQX0rzUQcnKSnjjfb
         UfYUU9QzKZMTxOGaxPaRQzldthedAJWfI9NbM55oYR/HOSFgNK807vRW7w8nFQPf+A4W
         jUEg==
X-Forwarded-Encrypted: i=1; AL+hErG9DGCQ/p+ABjRYo1vZzxhUtRtRaVkjOujSW52QJ/MuJLUPpp3MTrIhPrKPR0cLEV+peh86C20=@lists.linux.dev
X-Gm-Message-State: APuU4Z8EvMeGStRPrNq2pUMOhnwvoraJqtCEDe1Jk/97wyl1p3Um7UWe
	ZYugY54BHPV6Ptxv1hkAfIV/kTpWF8x8k8nYnxdLTfz81GlQiDp+ASln+VhKDjv/pbo+XKNTfJA
	KMFb9/ueDdpcxRtUQvvPvwXeVjZAi3Pb4p+j+bAck
X-Gm-Gg: AZFdTZefAK2H8cmnrRYWAv2D4vYF3zIajwpLTM6w6TJant+baGUZH8cVpz1PmoIqI5a
	9YbjOnxTgG/4GE5SdJ0p6ypwgJBDbArzgfwtqOZlhrSxePwm1rI8dhRgkHvErJpnQfe34oToSJu
	EDeGyVmWcx2uEhX9Q5pSWDqeT8H/zkcwuekp8nIUsMBmrheEVL8/2/L27WgqzeZHLpVaS1piYzb
	USOcP7r41OXdZeENYQEg7wQKA8Rj/D5uifn33sUxXNJEZQ2velqu0p4ZTB/NgSo/DpDs9DGvde6
	GpKuMEcFs6NM9IhsBhcxFJo1ebalvcwv4nICwN8K43DL1Kg388BgSWlcRgefqIKCnBhkjFo5MOA
	USS67wgpXF6AK5kd81/y/ROEQwr+O1eM4xHIDf1OpEEPi+rloFCk9q+GY03QjKg8pQjM0oI2Ew6
	GUrBFymDYRY+5kAQiRz+D+retRtMoAfkux5oN5R3Jnenx1
X-Received: by 2002:a05:622a:1386:b0:55c:7f3d:260f with SMTP id
 d75a77b69052e-55e38d86e91mr184709451cf.63.1796726953072; Tue, 08 Dec 2026
 02:49:13 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b17dd5d.fe9f304b.d2479.0220.GAE@google.com>
In-Reply-To: <6b17dd5d.fe9f304b.d2479.0220.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Tue, 8 Dec 2026 11:49:02 +0100
X-Gm-Features: Aa3M54pt-l6gTDp3NO5NCo_t0ctmMp21ou77Fm_vdNClH6w1nk568qOmfpoKU1Q
Message-ID: <CAJWNTGy6_ObasUhjYO9KSYwygwpH2xRHttSXP-wV93VL56j6=g@mail.gmail.com>
Subject: Re: [moderation/CI] Re: loop: retry short writes
To: syzbot ci <syzbot+ci46c0d0336a255a4e@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Tue, Dec 8, 2026 at 11:35=E2=80=AFAM syzbot ci
<syzbot+ci46c0d0336a255a4e@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v3] loop: retry short writes
> https://lore.kernel.org/all/20261201204920.2835539-1-ville@vmb-tech.com
> * [PATCH v3] loop: retry short writes
>
> and found the following issue:
> WARNING in lo_complete_rq
>
> Full report is available here:
> https://ci.syzbot.org/series/1a1857f9-8b9e-456f-81c9-74349d0cb105
>
> ***
>
> WARNING in lo_complete_rq
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      e85a061b9d58c0d3b4d00d15362e07882475d19d
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/860e42ea-6464-489c-aae1-1e76b0114=
8e9/config
> syz repro: https://ci.syzbot.org/findings/7270bfb5-8a5b-465d-aa34-06fefb1=
82ae1/syz_repro
>
> ------------[ cut here ]------------
> !IS_ALIGNED(cmd->ret, SECTOR_SIZE)
> WARNING: drivers/block/loop.c:297 at lo_handle_short_io drivers/block/loo=
p.c:297 [inline], CPU#1: ksoftirqd/1/24
> WARNING: drivers/block/loop.c:297 at lo_complete_rq+0x24a/0x2c0 drivers/b=
lock/loop.c:328, CPU#1: ksoftirqd/1/24
> Modules linked in:
> CPU: 1 UID: 0 PID: 24 Comm: ksoftirqd/1 Not tainted syzkaller #0 PREEMPT(=
full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:lo_handle_short_io drivers/block/loop.c:297 [inline]
> RIP: 0010:lo_complete_rq+0x24a/0x2c0 drivers/block/loop.c:328
> Code: 85 f6 75 d5 e8 47 e8 76 fb 48 89 df be 0a 00 00 00 e9 a0 fe ff ff e=
8 35 e8 76 fb 90 0f 0b 90 e9 57 ff ff ff e8 27 e8 76 fb 90 <0f> 0b 90 e9 49=
 ff ff ff 44 89 e1 80 e1 07 80 c1 03 38 c1 0f 8c 05
> RSP: 0018:ffffc900001e7c70 EFLAGS: 00010246
> RAX: ffffffff86523909 RBX: ffff888109279000 RCX: ffff888160475a00
> RDX: 8000000000000100 RSI: 0000000000000100 RDI: 0000000000000000
> RBP: ffff888109279128 R08: 0000000000000100 R09: 1ffff110478c6e84
> R10: dffffc0000000000 R11: ffffffff865236c0 R12: 0000000000001000
> R13: 0000000000000002 R14: 1ffff1102124f225 R15: 1ffff1102124f203
> FS:  0000000000000000(0000) GS:ffff8882a780a000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000561ca6ab8950 CR3: 000000017326c000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  blk_complete_reqs block/blk-mq.c:1242 [inline]
>  blk_done_softirq+0x10a/0x160 block/blk-mq.c:1247
>  handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
>  run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133
>  smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
>  kthread+0x38b/0x480 kernel/kthread.c:436
>  ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
>  ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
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
> [axboe@kernel.dk bvanassche@acm.org christian@brauner.io hch@infradead.or=
g linux-block@vger.kernel.org ville@vmb-tech.com]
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
-upstream-moderation/6b17dd5d.fe9f304b.d2479.0220.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
