Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798588361;
	b=lhynVQfeG5noClQ8ofJF0jAGn3lksQXYuTU9Fponnbff4dYxC26WG2ogAZ1QBfEOLG0e
	 cmMv279/nFDRBC0HWAv9ucfciWg9J5FdxqmXbJCb8FLeGxA3QY2byRp3Nj+1Teld1sram
	 MyNUMeOxlhQmvR7AZbPXCJ1o3TG8EPhNBqgLia8TDGBr3Yop/6gtBHMVquhzuCqlCf6Xm
	 LbLFZEgu1FnWGFGt7cepumK0XUJh2UuXiPLA4jmmrDg6WpLfdOvFD9REhGDWmqxfbf69b
	 xpLkexE079E4ph+Tz8SYzqcHrE+lndxyF7gj4pQdBY7CP+38kD5CW4yGYe9DUYmu9Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v8Uqcf6d3UKB7SWOMueh3z7boWAXCelRfD5CQ1G3mCo=;
	b=ZJrAnRQdlvHC/KSor9jVw+OJuFJ5K+i5TAw1KViuX5TUzdQVPU1nUi3iKeAyyhr8ms4u
	 Fg128yy86ui38N+DNrNADrAv+UIub2jJDe6an+9Owyjrmm9MfIvWdqjzRWRGfOpVsvwh1
	 8k9fgRT34GWHGngefegI0O7f6pGsoDwopZOQhKU3XqEShIqyOKnn7sxkORKEMbOWRklqO
	 ZnrS+hNcXYyoWKN/WT5XIwPZSkwDr3wFa36yTyTHlD31dvlIHIdp0H2K8pHCsmLPB+2Bh
	 OkRDQovwDEv/6qjsjxLcTd+tlV/bc54qXzi7R1TzuIfcUa+2qym5rXZlnoD/2p0ca0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Crl0C+UW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788E2606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 23:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Crl0C+UW
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-7309ee564feso4628334eaf.0
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 15:52:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798588359; cv=none;
        d=google.com; s=arc-20260327;
        b=TOVOAG02GZYhkfI50eBUBiAPTm46RwTYCEh7ii/o2Rc8dknmVYj89+S/g5GlWwwJpA
         He03X/eBsTkt/oLMpt6ZFyfpGVn/eY1XXU8nmRTWHX3e2GzDpLpHZ6XeCSZ4X2ms8hkC
         wUPRoYZf/Xo23E2GGrgEFY/XuNEikEOoP6bTNHSDdAUIIc2pJo5gjVdbfapGKltgjKmL
         N3UiJFoOrWogzmT89oXF8JQz4O7ogqYL4IUnA4u3cJPFkPlpVe6uQvF/flCumlZxPHpY
         DH6LoOlS3qqHhR4HDcQ/box3qfJDSlAqDeFEfr46cmpjGGtc9wPBnjtYd95UTv5RyAzi
         voFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8Uqcf6d3UKB7SWOMueh3z7boWAXCelRfD5CQ1G3mCo=;
        fh=uQeEmbsy/RxRniciv32eDosWFP1MUCbDDZHcDE3xv98=;
        b=GVYskJpeGmgO7ZP0LvXgh3DsFkC04gFxTiZShbpbIDsNm84cGStrX+FDPIVLxiXZik
         fgoUh8xcuitdFBRUnO+/X5jkdXKB8p+xmzyWF1QXVOBdMCP8769my9HmDtagcahKjLB5
         VGhMzvO06DXAiCEZMJF7rSlyj2sW+NZrUHIacWPGi/qfm5fTaBSxx5QHyIT2mdwFXJB9
         gWtB5xMcbX0/i1HclfC3yLG9A6nusAbcHpCXNFAT1WSgN8hkC8jDQsFPCN/NuDFjVHW6
         Dh7YtSEE/SuawIZRD/L35T6i9v/ACfujH587pxay9eeJfEYf+Js44ZDeQgDSWh6vH7WI
         fq2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798588359; x=1799193159; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8Uqcf6d3UKB7SWOMueh3z7boWAXCelRfD5CQ1G3mCo=;
        b=Crl0C+UWOtf4vexgdN8l8GVFdzFMYHNXtwiYvqVAfzGtoE4tcP8G0DXaJFc66yzlSK
         Azg7aMP1R7y2gFTV7goMFw1H+L8gdy+fU/0CljZcYZ+OnNMTsbwBHBKBnaNvLsDa88NZ
         80zM+y5Kcrnr46b0wGfBEC/aJNJqNtCLgPyq8CP/fNZkHcg/KKcBhqXWxut4f8LaFp7U
         b6U/Gl+7jyZxKNscxurLq37XimPLfoDHvGxT/hbcTfBuIOtpL1BjB+Z0BIFY+PWzevQS
         a3STzgCh98Gn21QR/L+TdmEgjzeHq2eqWzBrG3OPKWBoVxklW86zOP4ruqWFRHejgsW+
         c7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798588359; x=1799193159;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8Uqcf6d3UKB7SWOMueh3z7boWAXCelRfD5CQ1G3mCo=;
        b=sy31XFT97uM09D9MWRG5h+2cXbtr1Ug+R6nhtUtJRHTIamAClzwRQA/I/OK6K8I2+f
         bLifNd1p4DMLvi27gLESnI+qP8qCzdFJpnCPx8MhXy3uNEb3c/olILa+XbgtBXZckITi
         evM3Kil0lQbakyolBfmwyMvhz+rOVOFn/ByyZPlVpepjI9Z0BtD4Pd3uZ9u/coTNuoYn
         Fx7ka/tbyKnfZWO8LXriASdKssickoS8Zcf15KjVD5rthbbkhNGwnJPxTreE274pwZtP
         +kWivJhUyrZTaQFVSYJUuGvRSLw+Zw3/tpHzSMUbR+4o4+2OMB7+W/U90zdvgVp4lH9N
         7WZg==
X-Forwarded-Encrypted: i=1; AL+hErGqI3IFYHq6dOnpim7wGY1KSN5JegeF8c6h3a+2O1M1kYnNbUqzeeRGqAgYRhaTk4V2d5Y1Cuo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHihrzXgeYNHjORTrrZB+KfSiJ4pgAuyKIkaKb4ZvI201t5M1U7
	jbl75G/7vaENH0ySfvG+9JcDqjQDTjPpuOhle4l70YHzoIdi9qBXL0hnmGerrTVKBIiibbZEzbc
	ZOwwNXkA/g+68wleOe4QPrXULyh+QDFpyoFYoQnd1
X-Gm-Gg: AZFdTZdXCBa13S3a8V5fMeHZJ2PYmyTbKkTqmZyuNdOGf77WgEHpDB2pStCb1EDWUlV
	vqHKwYDEbbe10ii7qJB5Yx4dPGpcucm6rz/A8iN0Ca2MNAEiF4zRCZl7m3zZMGuzsP8vHJKSuxS
	B/RKgBnAiPbWJdtC6mW5FSNBrv3xChmjX64Jp4ek/AeMCKc0mb/Yb4u4sEYBgngln/5Q4oe5XO8
	8S/rdOMxC3/tcgBLT85Hj2hZ844nwEIRLq5s3Q5OcLcNPpY8d7n6HiHJhjEIENs0887LgOv11YP
	DtvzrjOjghKbYbGAW95GSDDgUT0wjmAv/Div4/Xuf5YQUt61bJPYCbrj/xGTtw8+NsfbS3xwPXl
	WSfGtuNF0DG/4VWkpBPEkfgsPOzl6/BOeGnqun92lnRCHRGUQsfIqbLCZZShy4In/NWi05/wX7f
	mJKsZTvgn2EuXEFxcYVPneFV/EY5vq29rcjhHJEuMHzq+YaXwCEQaTIn9R4h9Tx9bhm9ky2g==
X-Received: by 2002:a05:6820:81c4:b0:70d:9d05:de7 with SMTP id
 006d021491bc7-73ac57195edmr12938830eaf.33.1798588358708; Tue, 29 Dec 2026
 15:52:38 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b343239.00b9346b.be1cf.076c.GAE@google.com>
In-Reply-To: <6b343239.00b9346b.be1cf.076c.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 30 Dec 2026 00:52:27 +0100
X-Gm-Features: Aa3M54o37ST7OKYOH9Lq7aXHYgYfu5YKM9_ZlC3azxGoepPO-f45onDcwvkEUBE
Message-ID: <CANp29Y5Gxfdbn1=YFJLFQDg9YOL6wKTgbca1GbF02ExaPsXO3Q@mail.gmail.com>
Subject: Re: [moderation/CI] Re: io_uring/net: pass on the wakeup when a
 polled accept fails
To: syzbot ci <syzbot+ci2ad68b24812dd230@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Tue, Dec 29, 2026 at 11:20=E2=80=AFPM syzbot ci
<syzbot+ci2ad68b24812dd230@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] io_uring/net: pass on the wakeup when a polled accept fails
> https://lore.kernel.org/all/20ebd96a-e82f-4643-a3fe-79bf3a64df1f@kernel.d=
k
> * [PATCH] io_uring/net: pass on the wakeup when a polled accept fails
>
> and found the following issue:
> general protection fault in sock_from_file
>
> Full report is available here:
> https://ci.syzbot.org/series/0ed69de2-363f-4c2d-8f22-7a56c57aa8f9
>
> ***
>
> general protection fault in sock_from_file
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      3ef2b935f9cb583f7d01718962dcb6e136f76335
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/061caca4-4fec-491f-af27-3032b12ca=
e5c/config
> AI triage: https://ci.syzbot.org/findings/632b5dcc-61e1-4dd3-bd01-d27b858=
67747/triage_trajectory
>
> Oops: general protection fault, probably for non-canonical address 0xdfff=
fc000000000b: 0000 [#1] SMP KASAN PTI
> KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
> CPU: 0 UID: 0 PID: 10156 Comm: syz.2.1102 Tainted: G             L       =
syzkaller #0 PREEMPT(full)
> Tainted: [L]=3DSOFTLOCKUP
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:sock_from_file+0x26/0x70
> Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 0=
0 fc ff df e8 25 04 e1 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00=
 74 05 e8 be 1a 6c f8 4c 8b 73 58 48 83 c3 48 48 89
> RSP: 0018:ffffc9000ffdf520 EFLAGS: 00010202
> RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
> RBP: ffffc9000ffdf5c8 R08: 0000000000000000 R09: 0000000000000001
> R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff11020dbe580
> R13: 1ffff92001ffbea8 R14: ffff888106df2c00 R15: dffffc0000000000
> FS:  00007f340047d6c0(0000) GS:ffff88818bb36000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 000000110c39085b CR3: 000000010edb6000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  io_accept_fail+0xf2/0x210
>  io_req_defer_failed+0x1fd/0x410
>  tctx_task_work_run+0x853/0xd10
>  tctx_task_work+0x3f/0x60
>  task_work_run+0x1d9/0x260
>  __io_run_task_work+0x368/0x4d0
>  io_uring_try_cancel_requests+0x584/0x640
>  io_uring_cancel_generic+0x769/0xd20
>  do_exit+0x390/0x2430
>  do_group_exit+0x22d/0x2f0
>  get_signal+0x1214/0x12d0
>  arch_do_signal_or_restart+0xbb/0x860
>  exit_to_user_mode_loop+0x10e/0x770
>  do_syscall_64+0x336/0x540
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f33ff5a9c99
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f340047d0e8 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
> RAX: 0000000000000001 RBX: 00007f33ff835fa8 RCX: 00007f33ff5a9c99
> RDX: 00000000000f4240 RSI: 0000000000000081 RDI: 00007f33ff835fac
> RBP: 00007f33ff835fa0 R08: 3fffffffffffffff R09: 0000000000000000
> R10: 0000000000000001 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f33ff836038 R14: 00007ffe795a7e20 R15: 00007ffe795a7f08
>  </TASK>
> Modules linked in:
> ---[ end trace 0000000000000000 ]---
> RIP: 0010:sock_from_file+0x26/0x70
> Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 0=
0 fc ff df e8 25 04 e1 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00=
 74 05 e8 be 1a 6c f8 4c 8b 73 58 48 83 c3 48 48 89
> RSP: 0018:ffffc9000ffdf520 EFLAGS: 00010202
> RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
> RBP: ffffc9000ffdf5c8 R08: 0000000000000000 R09: 0000000000000001
> R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff11020dbe580
> R13: 1ffff92001ffbea8 R14: ffff888106df2c00 R15: dffffc0000000000
> FS:  00007f340047d6c0(0000) GS:ffff88818bb36000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007f26a23fe2f8 CR3: 000000010edb6000 CR4: 00000000000006f0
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
> [axboe@kernel.dk io-uring@vger.kernel.org]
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
-upstream-moderation/6b343239.00b9346b.be1cf.076c.GAE%40google.com.
