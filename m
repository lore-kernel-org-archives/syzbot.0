Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281048;
	b=p7ecQs+CKCqPG24JJY/VnertwUWQfAh1aYti3sxHEt8xFRxCJfujZ+th6RMUJFyRFYYt
	 QcWo4GJI34EUdLCM23wmuy2JCWzP3G1qURW7Am6uS2NnIBP59cE4ak08idNekk7euOSg1
	 gbZ0PykvpZDoYK3ptGdVmUyC1AhHCWq8dhtdGNcisW5wgn+rOKWiQYmR2qo+3dKqjlq2w
	 oSE85F1c+Stq7u25jeI3Smz14JtvN5baVUUVY1ezRpPNf7cF0vamCzgK2L1bg3e7zePee
	 7U6J/DrKKGUdOtOLTHb7ZSfsqp0dePidIudZ+KeDnRHSefkl3IuUv79Sb6FbjgRterg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u6QleGCpJri534WvTTkTHuHfHc80wmNusFGgIBUzy3w=;
	b=1yARmDipKuZIKKO4yHQroAuf8IReTqTy4uYyHoDOxfH0TNL6LxYi+3ArPgQW2/8OZVsR
	 j8mgfiF+2S4Bgaq+YwqaGtOTyxCd8mL59yarArBHEm+r4rmLeekdvoX3nVLu3MDCISi8H
	 hM9/7d8eP9LycQLyjVZIqFrIlTDNwQboRFspN/cjpJp8lGQL+ASEKYtpKX27istYjNdT7
	 UxLFwV/wXCEbixdSDFxq8JuRsU4v9lepevCJf4l515xtXDBpwuKUXKxpmSz5HDiyFWvP+
	 uPs2Gt0Sph+AzYLzBC04+7M934mNhyTa6Qy1KdmtFE1gaDY4TQhKR4NSFi5JT3B+/2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ar/0lu1Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BA3606A322
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 06:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BA3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ar/0lu1Q
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8479f46ecd8so5644820a34.0
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 22:57:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796281047; cv=none;
        d=google.com; s=arc-20260327;
        b=YXV3fhtyCLD4HxphwiNacJsWcGtbPtMA0PgChsTNAdElQTx3RL0n8C7VSHOnAN2bUL
         X6ebfHJPjJDlqTyu50Q0zQXrOYPdCUCHGd2dTgEZPyMPvfAl6gxz3B7XCOb6oHY9lB/Z
         37vuMKRXKFEUrX9Vda2HdFNrP8jBN4hdOeZGn+C4tL2Sg/Gw9BW73OcTAJn+9XkrzZUB
         O0SVbFPncsxcJvEQ8yTaouUijyAzf5sSEqNjGf3c8Ojy+IiJ1iVnNrzacdmSpMCB7xrj
         vEZwi+jM/B6eBYgGfmm8U5KAqNUyuvYSCpbJaIboPF1UnfphogJqrYGvm+J0diQwsnDq
         SCdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u6QleGCpJri534WvTTkTHuHfHc80wmNusFGgIBUzy3w=;
        fh=1IMAFVp/Zs3BWlju6UcmQTz0kUV+YHUdo2YOKpoO5g0=;
        b=RKApGSAlFBBiTvgnuH5WuVH/CKpj04uVcSVrQL0+jgRJpRyXCLqnmDPvFb14mpHm23
         5L9Fv74sBi7suNuKm5RPidAPIKXyy9qyGGQAUVb6bO3ec4DgOw11StLJAavv9yCBbCGu
         1x5c5rwcs0o24v6gncLfy1lOCOiAot2kKZ3LdrJxeCXL7GFXh1BdHGHu4RSYoUHftxyH
         UuwhqYq4LCxboprwhOxirKwaxhodxskkje60MI9NRuFt/1wy6NWjN05dieUrH/TzY0NC
         BqLcIQ/xpbJZMdRtQurXc/pn6tBFhTJVox/bGCjUml/7nAWHLyn7LpE2QYyvSpdpsRfQ
         39iA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796281047; x=1796885847; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6QleGCpJri534WvTTkTHuHfHc80wmNusFGgIBUzy3w=;
        b=ar/0lu1Q1XB+KBnmwzbAbJhhbXZn8nlM9PzYTz/tYoByfU78KLXVK4N1xMdijS/n1k
         4+Y90qatEnhjvy29t2ueZrKIUoobSzs8YwTX1vZPANJx3LOH4fGHkWpN3IQCsSiGAzTY
         hQUTF1EoTbmqO6uF0DcJOWTEXrA2F5utNMnMCGdzPanggcMtnLp5ZDVrPtRW85WX096H
         gGlFLzg0YhqwrunEs3tZqTgBcf9EVcluefkkktbzQVCaKvs++83L6VN6x8ZFU4MqA9a3
         +hq5tO/y9UG+qoWCRX1TThOAGtZGbgBNEpp8PPbFtRip0hg+Xiqs5/1Y8IhC3Cd0O9OY
         Oycg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281047; x=1796885847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6QleGCpJri534WvTTkTHuHfHc80wmNusFGgIBUzy3w=;
        b=akcue+S0jSj/IaPcoLvt7yfHI6673BnyPl7ZP9HZvIxtGuwkffuG0OWcC1rjWcwrZ1
         /1De4Z+CLSlOrg7HzmXQKVd/GUC5zWY7RQHjfG/1B0d3bbj3ym6kVvOVyXJ2TChvSxB6
         gqyFnwft57ZTjx/+xy08tl3EwhBB9ZxWvGn8nNtJwHvZriYQjqz1BvgyOYx8S7XA/oWS
         0IPVLt5aULRlyBm3gG/FdLrYUjYbtbgf9x4ZP2yjpd8X2Ju2BDuprqPF0d0imK8Fp/KT
         ctfJCNqKvyxOxIeiPFNzG8u1wl7MOUQs8O4sMUfSX3A5TfFxsk27uuCDeRmTMUlHaUKB
         SRvg==
X-Forwarded-Encrypted: i=1; AL+hErH6gFME3tyYMe+eIRArP6Xux8yZC6QsFtkexqVu+2Pb1+1GzM6fVBEZrH54ChjeGTQbSrFEH/w=@lists.linux.dev
X-Gm-Message-State: APuU4Z82gQtIVOjl80d5Hf/KLLpEWC7EQZsntYt1WKU0arN+QghRgLGR
	/EaHfHGRsOuLvkHAVmBwy/c5k0WgOidUp5+LcUJCnh9WmNJZazi6NJZ9kr03+Sa3i+8vfQHixx0
	7DftpzREkTWCg4GpCFAZuAD4PIttEvs1UJgo86V+9p516x4jw+cUZBkqjKvg=
X-Gm-Gg: AZFdTZe+2AmZSAubfy8xBdgSI3fdqsnwS0EtB4CVd1W0NH8r1ePcc+1uPFE+dKCh6O/
	cpUuOEOLl+ggR4g+rGvk0SN7AoHfO3ufROKX3VoxcTToeH0Wih2B2XRc1pcQa0d9xElJjQhpDtz
	jENOtzrwk4tLRFCcKk3cmeWBUHGmiMain8AvV/DEgokYAW2yNeiVccAS9MSibTgz4WlHYw0fFya
	KR9rMQGLEwO1UxaiJlhdpOA2lGQ4RIe1MlW6YU3x1tA9zZY0arCWm4PW23KPWUkVE2EyYyViZE1
	zGCqdzHxD3bSfBJu2kG11SSr2Nz3njNG1Id0J8/EB1bXdLm1GkWBgmjedBwhT/okA4u+FWEMVMY
	FTsCfkuG8ZDGUuR7LmuxasArBMU15CjT2FgELIsECHMce5XNTpHG3GpXRjgLvxBliC+B+IaVZke
	XhwW342VtzCJ+moovyqnCrNhaBaj4TKud8k4iIA2+ORyJBF1cK/a1ZqbzamAUSMRt+Sx1gSZiuh
	X14zv9c4Q==
X-Received: by 2002:a05:6820:1611:b0:71b:1c49:5f22 with SMTP id
 006d021491bc7-71b394ac401mr35238872eaf.42.1796281046553; Wed, 02 Dec 2026
 22:57:26 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b10a2bc.8e3793c5.1bab8b.1370.GAE@google.com>
In-Reply-To: <6b10a2bc.8e3793c5.1bab8b.1370.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 3 Dec 2026 07:57:14 +0100
X-Gm-Features: Aa3M54pIaBRmSjJqEKfpAD4r8a1gTHOXleTs0Xv1kEhQbPTJgQBf5CbYoOfx1Vs
Message-ID: <CANp29Y621Yy0eHmteHQuBdfWqNYA-UHVNxuWGn2uLbnmGpSRyQ@mail.gmail.com>
Subject: Re: [moderation/CI] Re: xarray: fix index jumping backwards in xas_find_marked()
To: syzbot ci <syzbot+ci5d1d047a62c7b434@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Wed, Dec 2, 2026 at 11:59=E2=80=AFPM syzbot ci
<syzbot+ci5d1d047a62c7b434@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v2] xarray: fix index jumping backwards in xas_find_marked()
> https://lore.kernel.org/all/20261126190847.3064508-1-heyheyco@gmail.com
> * [PATCH v2] xarray: fix index jumping backwards in xas_find_marked()
>
> and found the following issue:
> UBSAN: shift-out-of-bounds in xa_find
>
> Full report is available here:
> https://ci.syzbot.org/series/c1effee3-f992-4c4c-a1f3-63e64e1fa823
>
> ***
>
> UBSAN: shift-out-of-bounds in xa_find
>
> tree:      mm-new
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/=
mm.git
> base:      7903e5d4dcaa83ff649ac1573619e7dc35c84116
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/5a93f427-8e6a-4190-863a-de5526fa8=
d7c/config
>
> ------------[ cut here ]------------
> UBSAN: shift-out-of-bounds in lib/xarray.c:1530:20
> shift exponent 60 is too large for 32-bit type 'unsigned int'
> CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(=
full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Workqueue: events debugfs_reap_work
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  ubsan_epilogue+0xa/0x30
>  __ubsan_handle_shift_out_of_bounds+0x36d/0x400
>  xas_find_marked+0x106f/0x15b0
>  xa_find+0x17a/0x2b0
>  debugfs_reap_work+0x97/0x210
>  process_scheduled_works+0xc5d/0x1650
>  worker_thread+0xa47/0xfb0
>  kthread+0x38b/0x480
>  ret_from_fork+0x514/0xb70
>  ret_from_fork_asm+0x1a/0x30
>  </TASK>
> ---[ end trace ]---
> Kernel panic - not syncing: UBSAN: panic_on_warn set ...
> CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(=
full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Workqueue: events debugfs_reap_work
> Call Trace:
>  <TASK>
>  vpanic+0x26f/0x710
>  panic+0xc5/0xd0
>  check_panic_on_warn+0x89/0xb0
>  __ubsan_handle_shift_out_of_bounds+0x36d/0x400
>  xas_find_marked+0x106f/0x15b0
>  xa_find+0x17a/0x2b0
>  debugfs_reap_work+0x97/0x210
>  process_scheduled_works+0xc5d/0x1650
>  worker_thread+0xa47/0xfb0
>  kthread+0x38b/0x480
>  ret_from_fork+0x514/0xb70
>  ret_from_fork_asm+0x1a/0x30
>  </TASK>
> Kernel Offset: disabled
> Rebooting in 86400 seconds..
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
> [akpm@linux-foundation.org heyheyco@gmail.com krystianmkaniewski@gmail.co=
m linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org linux-mm@kvack=
.org willy@infradead.org]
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
-upstream-moderation/6b10a2bc.8e3793c5.1bab8b.1370.GAE%40google.com.
