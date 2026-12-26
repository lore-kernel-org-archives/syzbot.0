Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798276669;
	b=LyjoSUjEv4Rxzje4bGPx/QpA+XJ7tyScyx7BeATZw7uwMez+5IDWNCi/8GA3DLNY36lB
	 vV/eK8cXLbymU+VN8PYjJq87UiC3Yp88zoXXWxYKzQx5WnKJUdnZ52GSoM91GQGWlx4+F
	 TESGijQR2hPvUxVX292aXIXBzcAN5srxXIzM8QZXSGfGHIZBhOclsDiSCT3hZl50pfx26
	 EICr0Sard676ia7kMC3uG0qV2XkNSrqJ5lXq+PUp2cVuFmKko6HK6xxUIDVLBSpyggu1y
	 YKajK9vlnln9ysWfU5xQIr28lDiHdpod3pUJMT11I7Nrp4GzT3G/dAVKwELlswwaH5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2a1pz1MLRZImulGQM0b7JC63YfzRxykzBTgDN/iRFmU=;
	b=qjGL0PNi/bBQ13kQeGD/iC2BZYQSF8wX1agBZUrMGKvnEBVfQNhrNSBZ8YWP+CTV1yEe
	 pLIzE73TstVpA09KzkDXfZwPu7D2MKmN+iUsheoAmE+b7EFm4YGnOIcMCx+NVyUUhuvSw
	 OBXJ7T6yZ3QkjxTmyj1jCWl1K7bsL02os5abjF+7ieuCo9odn/oaV+F28MPSZIylRHYXO
	 YHTacP6wk7vAS9jhCQXORqG95BB5vIKprVWfg6kcxuzz+bCEMNnrS7u5A38+3OBIt5RD+
	 ARkUlpqz7RH3mAJx/dvN5TlmnKtY5AhQIOk6thSjlgPEB+VfiwMmX94z/bB6iCIFc+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="A+w3MDF/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385D9606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 09:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+w3MDF/
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-73d0b393271so2082834eaf.1
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 01:17:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798276668; cv=none;
        d=google.com; s=arc-20260327;
        b=NHUyRkseKiiIpVlcUvkPFYq7xfhHqRDaDHxRPIhQ4hzATx45KTEYH6exh3SxV5yCNJ
         kSWYPqX5safh6tl0EiEhl6qm6oFVmoYEz7HM0GS+TT0px0aJUcwz/zp8UUL9qIzTOyib
         yTkaUGtZQGP7JkrE1jdX8E9KIk3f1UnQHMjly2a4kc0vBUYsv1D0/fuMlN6Vc+f/XYHA
         KDy85yzN1YEXkvKDtxvelBgyZQE9sjhPXTJc6lno66kvL0WaRqg7tFAYR+i2JGuReI+v
         avlm50kozUmWQusJuiRM1MqSrnYJJCfgrdKGoCSBw5P/wMG/dluLb2HR2gfZ331xhWwg
         NtvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2a1pz1MLRZImulGQM0b7JC63YfzRxykzBTgDN/iRFmU=;
        fh=ANbftKStTxomO7u8h9Vl0s05SN8ON67rwsD0DHa+ycg=;
        b=kFOEMd0tN7EBN41bcIlEqTRrL/N+MLzE+HH1YUwnnZP9yXV2U0NGQDOj1sWKstc6kp
         ssNGCCQH/mZnzFAm0NmOdfmbaHzyn1m5HHRFsYaWrd9+OLQy1khiDSPVJcMqLnnOnO2t
         1yHf4lvcULvSPW55+caAHmy5VzR5ZwOMuhfqB9l13/TsfizgWrS2ptN/231u4Yv5NSli
         fILLts+nOeQsO0Shv7XAFMY0QR06l6kIAG6tLYrZ0hGjrsFWp79y53vjcVtBAIdTdLov
         E4PA/p1X4R/y+im0H/AIwq1uJ12ztSISIBeNjvwJ789lmOogHlvUK4Fz/WVGzcSCgLu8
         NYzQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798276668; x=1798881468; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2a1pz1MLRZImulGQM0b7JC63YfzRxykzBTgDN/iRFmU=;
        b=A+w3MDF/ZDe/FS2CzScotZMfEjYHQd7G6HVnEiCECcZL2ioK1Ho0X9HGGi5pSErbeb
         ZkXi7yltaq16Ss046hD3AtixJpQYSOJAH4dQoDsKoziDoYL1HjMpJdW7Zo7c6mGEEYi7
         G//DctKDLXeWXmW80QYF1vS3gduMzHtUC6yiKGlac+lKciMZ+JmMPxb4O+2VaMG2OKl3
         e92Of/21NBLCCnxJ/qOIqbTk4f0Us9+7SLpuNoqB/16yOAYlUerK+ILhlGvj0dePDwjg
         oP6+a8dNrJBmDzbZoHUA1R5jlFGCIYI7GIqPMSKGG9EGQdjl4D17pETU499rom9l2og9
         EqJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276668; x=1798881468;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2a1pz1MLRZImulGQM0b7JC63YfzRxykzBTgDN/iRFmU=;
        b=j0TRumugR8Az137IEHUCZxWKfim1uPze+iKmhCyo5oFE76s4k2/ltsSntlkQmAX37g
         qmpkyrBnKq6GWBxE2CHSZtxK3+frJL1dG84iBk7wDoAcf7tH3dhQwBFlUnYnsbfj0Zzh
         VknSdgFmB+xroEvd3JGN3BSRe+Qlc9K1ullkxn2VNVdL2s/fSZ0kLX2qcaF3RD8Qq/uz
         jkXB+wG+irqEJCpsygqUE9K+dqorwxyEW49OELtgYaVMN69luUm/1QK83b21Hfd8I4YU
         VcOFpT4+/h+o7b/AeviL7cSklxNV6gk47BRYvqwaDS8cNi+QS5uT5HI0isIILsN0aCy2
         bFUQ==
X-Forwarded-Encrypted: i=1; AL+hErFXT5h0yazPBfkeA0yy7INyZkU4u5xbS1bZueE7dzcY87WJy7WhoQ6oVO9CQgcOVc+nwObwY+w=@lists.linux.dev
X-Gm-Message-State: AB4q+uGiAK6QNPohubHi7bmjOxpi2oqeyjyQF0K/ynPlWwNThz9ViTUG
	01AWyOtc9ntrJh5h4k3TkFneN7fRgSFm+VI174t4nAIsPJZ5OuhY2zQz5c9Ae2NaRLi6w8fYNTG
	TSe6GDnu+rEcfPFAo/7nquUCt5NiMQPCG+2TExX95
X-Gm-Gg: AZFdTZenCnaSxIxTUoT9jTq2mfbEbVpPSuR+pExBCE+zfkVOR5kmjokrCuimIJFwE8/
	yLze9oFdGq3bDF06JH/3hUKHOeQLRAZFzAnUfenK0suoT3T9whEnUHyL0N/FBLkJTVux6Rv8xQf
	YinH60Xh3wGCHd+s7HOkwWLqaTojXUhCnEvztqO2Tk0kBU7cykNL0HrtWOTjtp2UqsGGaoWO8jD
	kGDZ3FypJ/V+AeBrvvASJMwrApUutDWoe8h75zoHTSAEXT4IlcYMfSCLNOD3GOYLyKCtett2qMA
	sx9Cza2F40pygHwnTnqhg5MUrfL82RM7863mUSsDpA/YwjWiUGd6eoIH/3/gBoZjkqw1Ap/A55y
	2KkHVGqhHkMDONzB+jtjwwKTs6BRz/6B0NUloNUeSDrM6riGJN3Av+sl5jEzPo1v5RQ3MloF9OX
	Zp7G+WoM81vK1tmSFWB+xKTCdzsAPRk2UNmozk6FSFEoQEDpfEcIrD8A4332NMPdpA8Lz/qvi9L
	Vb9gH5pHvQHgm/KdFL0x+AR9GJi3NQX
X-Received: by 2002:a05:6820:351b:20b0:71b:e2fe:5af5 with SMTP id
 006d021491bc7-73ac75e0d33mr6970112eaf.70.1798276667655; Sat, 26 Dec 2026
 01:17:47 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <85a9bb10-cfae-4136-9a18-b008697c7f58@mail.kernel.org>
In-Reply-To: <85a9bb10-cfae-4136-9a18-b008697c7f58@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sat, 26 Dec 2026 10:17:36 +0100
X-Gm-Features: Aa3M54oyKfwESIAoDwOojodiCb0AvYYY21-epW7yUgX8rUb5meOtygw39paQBlY
Message-ID: <CANp29Y5T15RxURJr=WRM5i++43_VEaf5=_L3AmmZ4izb3Qk1cw@mail.gmail.com>
Subject: Re: [PATCH RFC] nbd: stop reclassifying live user-space sockets
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

Duplicates already existing work upstream

On Fri, Dec 25, 2026 at 11:06=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> nbd_get_socket() obtains a live, user-accessible socket from a
> user-supplied file descriptor via sockfd_lookup(). Both nbd_add_socket()
> and nbd_genl_reconnect_sock_cb() pass that socket to
> nbd_reclassify_socket(), which invokes sock_lock_init_class_and_name()
> after checking sock_allow_reclassification().
>
> sock_lock_init_class_and_name() is not a lockdep-only annotation: it
> reinitializes sk->sk_lock.owned, sk->sk_lock.wq, and sk->sk_lock.slock,
> calls sk_owner_set(sk, THIS_MODULE), and rewrites both lockdep maps in
> place without synchronization. Because sock_allow_reclassification() is
> only a lockless snapshot check, user space retaining the open fd (or
> softirq packet processing acquiring bh_lock_sock() on a connected TCP
> socket) can race with it. When spin_lock_init(&sk->sk_lock.slock) runs
> concurrently with lock_sock_nested() (for example from sendmsg() ->
> tcp_sendmsg() -> lock_sock()), it resets the held spinlock back to unlock=
ed
> (0), causing the subsequent spin_unlock_bh() to report "BUG: spinlock
> already unlocked" and "pvqspinlock: lock ... has corrupted value 0x0!".
>
> The same unsynchronized reinitialization can also clear sk->sk_lock.owned
> (triggering the !sock_owned_by_user_nocheck(sk) warning in
> sock_release_ownership()), wipe sk->sk_lock.wq while tasks wait on it, ra=
ce
> lockdep map updates with look_up_lock_class() (triggering lock class/key
> mismatch warnings), and leak module references under CONFIG_PROVE_LOCKING
> and CONFIG_MODULES because each call executes __module_get(THIS_MODULE) a=
nd
> overwrites sk->sk_owner without balancing previous references.
>
> Remove nbd_reclassify_socket(), its nbd_key and nbd_slock_key lockdep key=
s,
> and both call sites in nbd_add_socket() and nbd_genl_reconnect_sock_cb().
> Reclassifying under sk_lock or sk_lock.slock would not fix the issue
> because lock_sock_nested() inspects dep_map via mutex_acquire() before
> taking the spinlock or checking ownership, and
> sock_lock_init_class_and_name() reinitializes the held lock itself.
>
> Removing this reclassification restores the false-positive circular locki=
ng
> dependency involving fs_reclaim, q->io_lockdep_map, and sk_lock that comm=
it
> d532cddb6c60 attempted to suppress. Addressing that lockdep report requir=
es
> breaking the dependency directly rather than reinitializing a live
> socket_lock_t.
>
> Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular
> dependency")
> Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket
> lock")
> Fixes: 553d28925fde ("nbd: Reclassify sockets in the reconnect path")
>
> Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular d=
ependency")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+a45a37fff2932eeed2b7@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da45a37fff2932eeed2b7
> Link: https://syzkaller.appspot.com/ai_job?id=3D13d707eb-82b2-4a95-a37b-d=
a01f62e225d
> To: "Jens Axboe" <axboe@kernel.dk>
> To: "Josef Bacik" <josef@toxicpanda.com>
> To: <linux-block@vger.kernel.org>
> To: <nbd@other.debian.org>
> To: "Eric Dumazet" <edumazet@google.com>
>
> ---
> diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
> index b2b27f90a..65532f138 100644
> --- a/drivers/block/nbd.c
> +++ b/drivers/block/nbd.c
> @@ -1238,42 +1238,6 @@ static struct socket *nbd_get_socket(struct nbd_de=
vice *nbd, unsigned long fd,
>         return sock;
>  }
>
> -#ifdef CONFIG_DEBUG_LOCK_ALLOC
> -static struct lock_class_key nbd_key[3];
> -static struct lock_class_key nbd_slock_key[3];
> -
> -static void nbd_reclassify_socket(struct socket *sock)
> -{
> -       struct sock *sk =3D sock->sk;
> -
> -       if (!sock_allow_reclassification(sk))
> -               return;
> -
> -       switch (sk->sk_family) {
> -       case AF_INET:
> -               sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
> -                                             &nbd_slock_key[0],
> -                                             "sk_lock-AF_INET-NBD",
> -                                             &nbd_key[0]);
> -               break;
> -       case AF_INET6:
> -               sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
> -                                             &nbd_slock_key[1],
> -                                             "sk_lock-AF_INET6-NBD",
> -                                             &nbd_key[1]);
> -               break;
> -       case AF_UNIX:
> -               sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
> -                                             &nbd_slock_key[2],
> -                                             "sk_lock-AF_UNIX-NBD",
> -                                             &nbd_key[2]);
> -               break;
> -       }
> -}
> -#else
> -static inline void nbd_reclassify_socket(struct socket *sock) {}
> -#endif
> -
>  static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
>                           bool netlink)
>  {
> @@ -1296,7 +1260,6 @@ static int nbd_add_socket(struct nbd_device *nbd, u=
nsigned long arg,
>         sock =3D nbd_get_socket(nbd, arg, &err);
>         if (!sock)
>                 return err;
> -       nbd_reclassify_socket(sock);
>
>         if (!netlink && !nbd->task_setup &&
>             !test_bit(NBD_RT_BOUND, &config->runtime_flags))
> @@ -1356,7 +1319,6 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_de=
vice *nbd, unsigned long arg)
>         sock =3D nbd_get_socket(nbd, arg, &err);
>         if (!sock)
>                 return err;
> -       nbd_reclassify_socket(sock);
>
>         args =3D kzalloc_obj(*args);
>         if (!args) {
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/85a9bb10-cfae-4136-9a18-b008697c7f58%40mail.kernel.org=
.
