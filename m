Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798590993;
	b=Sjn/ClEXtVaR9PE/RaJ5el/Q80jtVevddX1FaEh1W77++f4uhusutqMi4XR2WMSkVufs
	 /u03MxVO+DLtF14o/n5JUe2NGF9JEKRV+1JVKSgc7o6umG3U/iUrnfpAcBd+7OmU1YfkX
	 SomxWF0FEI7jkt1ICWXmXhu2TquoL/OkWSfsogZjnVsByLe8Q7ETeckhoCr+bOJiU2oCI
	 StMYvDe2sLDicoU5+AMolctS1Km3Dlmk2ytpT51E1YeHK3+G4I5vFugU3NhiC3I10Vtn2
	 MXGzRc2PRw5v13SNzWufHFrxQnCHZpXt0IknnyANmN7hTX5BKxHejlROpnRX6ZV434A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VAbTsI+XS75X/16FO9TJn+hEYnksW/xEskYnrFKixvU=;
	b=L++20AEOcZQh9D2cGBkPmPH8RIDzIMgn/qiA60m27PzFKvXnH00U9Flwqubxx7aJ3eOw
	 XxtkQLVFjsn5NKtRwtraSrJy9idN5HK3DYVPe4lFMJwWpc+4hC3YDVcz64mDYDWOLAwqu
	 A4DX6xbSPLuuxRygK12QeYdhEqj+Xwu+c9WyrWrdtLngFeo+SvB9Cx/Xcibs1/IgLg6xr
	 FWS7nFkdStdOb0f88Yl+YDgHTtRm0K9EFy5AJFAPNz/IlA2L2esO6Ti3uD/pia9SCMT7k
	 hlk1z8PkyzCtc3rNI+xKtoI9JAPotyZZXYk1Mf7lI4Z3dZ8EMJhvF0tCJLsF6cYMBug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1vpc3l1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4726E606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 00:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4726E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1vpc3l1
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7206decfbc3so3841682eaf.2
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 16:36:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798590992; cv=none;
        d=google.com; s=arc-20260327;
        b=k/I9hM25CHA/9vGb0W2go8zGO8uKAOWIkfz7jdwiXdlAbP4W1JCC1pcht0sJYHPOMj
         hQOuENoBPcpRhExkp59N1tYsDsomaUVCEowwo4SqvU9N0VubbmmDZhJC3TXG0qF/lHqF
         XmmGQ1UkKsQ/QXaEUtTjkfJMZrSKb4Zt9J10wi4X0xnlj5OHPi2DWURWpDkM6l3Ekmud
         xmSTAhDtmRUvWjAaxYfqHEHrriTqstxbUfgy54ph3ibkxaVnWhwYTnCEl171Vw9N58om
         u4Q1hFXsEd9OQIxVP3FPKOqwayBzjTieym359uZgqZUCv3Y+zl6gF/abEUPUwZHbxVdO
         Y3qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VAbTsI+XS75X/16FO9TJn+hEYnksW/xEskYnrFKixvU=;
        fh=5rq8BRJ5DIZdnmxts4MvhN2d3wmO+J20jW1EZI04hoM=;
        b=gXhiW+vhW6chWKL8XbEawwQtsWaZw+5rpUDjH8HxptL1ulRcLIbjcOtsdXM1jTxry4
         QlaINt1lr+jQ3VNs7G/AnikVA06I1hV9n8zRXMT6Juvp1Cj07QEPlUAEMfIhxhWeutwW
         xMQC5DaTiktyBOnYSffskbcU1r47lRrxXOOpxdwIglethhFo93L0S5js32kQqGXvKq7c
         zGOpjfb9y8K38O3vJlvEggNfX/YvEuHO/y5/ElznwE/7Ntfj6zLENMr4Vz113Lpa9V2B
         G+5FJK3iIxWPHl+lCEGVT+FhI8y8UkWiLV0/SLz7h0D4BtJ2wmmVxtnwCfE+SuxUtFuS
         gVLg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798590992; x=1799195792; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VAbTsI+XS75X/16FO9TJn+hEYnksW/xEskYnrFKixvU=;
        b=S1vpc3l1dVng089QzeVtlUpz/tUE6IyREnCv2U/HKT1b1MRB/grb9v8HuXjA0JkALt
         LyIiZg3jL32za4YveFJQMSoJTj6UHhVNruAyXTNzwKUcSnxTGYYiQu7RUq005aTgqctf
         hOCWeN04EBK4DrCdtnj0juY+6wiR8AXcfofBl8SWyndbwnuuFcHbl1qDkvlV71T2O/U4
         bo/FaWfi8JZKt72KowtM3HZ22INrsD9sMRoeaFDFBheu9fZsZ/719Kqmz58uGIW1hwSF
         7UpcztVqa937Tt/u8EV+A5gRXZKeGGbLboUWJfu6MXRzHgw0uT19qTa5pMZes/Ol17EB
         pfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590992; x=1799195792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAbTsI+XS75X/16FO9TJn+hEYnksW/xEskYnrFKixvU=;
        b=O2N64W4FujKsTtzt0g1L74Tapfp5LwLVzRu43+4Ty5V2jTu0aAFBHhNPvGDtrKT7Lr
         BQ1hY9nZgfotWQmkt6Ok4oFysj83fUawJ3hLBCTYGjNujAkPlQ8Dy4G1MO6fsjxvZv3L
         U8Sz7YIzmgIGvkygacJzoIAbesThSYsED85Xvuv5mHi2MIiNJgNydvSWWvjAlTUtb1GO
         7tfM1CJQ1xAHHegMOFvylotBhUvd5GAqVNQV5BfLWmIiyH1U8uWDIxAm/A0dZ/LZAizX
         cLUMakmPYRiSqgzYEpzLSr8ZlstUCg0uPUQ2wrKUiS6J+w7IU778U5CeuR0DYbjFiXqm
         bW6Q==
X-Forwarded-Encrypted: i=1; AL+hErFxtiVHkfsCbeXMW2hJiPu9obviZZZjbRK/xqIu0V48Y3NNV+Kh7l+Ld8FY4yatbgITAdNHYKk=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4EiHW+Ea6p/7gS7qvCR97QEpbv4JiEn1NxudYDtM2trX2Ez0c
	9hRM9Isw9p+x00wsUrVm15LNATyv3gQw9tjY0RSqZBb2PZC2aWZEvR1hnyERLNmsrVC3tN+Ouly
	7fW5i8SYaEjv8lH5mcKo8cfxiW7BpFzlv+su1EEGqHH9TTkPITWQG7RxZ
X-Gm-Gg: AZFdTZdOrQn3dYkuUP+QZp3UWmD3Wmdc6mGXt41FmGIQd1Kep0vkMYua6+Q4rkrwMde
	kCTx1xCRjZSZ+L4nT4NbbzQjvZo56zr2b8NRyY0cuf3j/1hW/luHOgigToGtj1gqnsysmlLzp1Y
	Y9grWtEbRbeeZ/PowZC2sbRgmPKLoozrhxd8DazrF6kaaSwczOQ5sj+XdrffdqTpoIdns3tQfeJ
	dFSnXmam8As8nRS4lKqzPcXnfvlNEsV8npvEIFNdK+u2uwM7HoyHlHTlgt9w7k0l7/pkbO1mR8A
	vRiOpU1YV2NJoq404iuWXsWoYOD8H4Oyb3qUwMtYAzTsNa2GNC+bYPIXBJOLBD5KKFIoEha9JYF
	mMh1I2acd771tqML/Rp9wP2TpnSKnkqoZmEaMZfg9ZFPodNd3yeSx4ppQ5piSxXheRYsL7UnWLf
	X7REiT/MPkHISM/4ClsHXpUjVUB2LpgnBL7KiQ/wJs0WZxv/eH/MNeji/aNyljyVx02Qf08w==
X-Received: by 2002:a05:6820:178f:b0:71d:fdc6:bd97 with SMTP id
 006d021491bc7-73ac667c753mr18548720eaf.63.1798590991672; Tue, 29 Dec 2026
 16:36:31 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <618a1743-5d6d-4a32-8dd2-9906ac2f2b12@mail.kernel.org>
In-Reply-To: <618a1743-5d6d-4a32-8dd2-9906ac2f2b12@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 30 Dec 2026 01:36:20 +0100
X-Gm-Features: Aa3M54qaKR5SDCiSZeygpuXPkVnXQpRi_HaGEFA5acCWBdpnNn8yOiihcNdikoY
Message-ID: <CANp29Y7SmVvpdoosyKmGbHS+nPtjJ+x1KxSsgTNp1ommN1Vvpg@mail.gmail.com>
Subject: Re: [PATCH RFC] nvme-tcp: reclassify socket before connecting
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Wed, Dec 30, 2026 at 1:01=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> Commit 447a7a3026eda85ac2738cbe6ee5ab066a39dad0 ("nvme-tcp: delay
> nvme_tcp_reclassify_socket()") moved nvme_tcp_reclassify_socket() in
> nvme_tcp_alloc_queue() until after kernel_connect() and
> nvme_tcp_start_tls() to avoid a lockdep circular dependency involving tls=
hd
> on TLS queues. However, once kernel_connect() completes, the socket is
> hashed and exposed to concurrent softirq packet and timer processing, whi=
ch
> can acquire sk->sk_lock.slock via bh_lock_sock*(). Calling
> nvme_tcp_reclassify_socket() at that point triggers
> WARN_ON_ONCE(!sock_allow_reclassification(sk)) when softirq holds slock,
> and even when the check passes, sock_lock_init_class_and_name() races wit=
h
> softirq by reinitializing the live socket lock state and lockdep metadata=
.
>
> Move nvme_tcp_reclassify_socket() back to immediately after
> sk_net_refcnt_upgrade() in nvme_tcp_alloc_queue(), before kernel_bind() a=
nd
> kernel_connect(), while the socket is still unhashed and private so slock
> and sk_lock are initialized once. To keep the TLS lockdep cycle prevented
> without delaying slock initialization, introduce a separate
> nvme_tcp_tls_sk_key array and pass a tls flag into
> nvme_tcp_reclassify_socket() so TLS queues use nvme_tcp_tls_sk_key during
> the handshake while non-TLS queues use nvme_tcp_sk_key immediately. After
> nvme_tcp_start_tls() succeeds, call the new
> nvme_tcp_reclassify_tls_sk_lock() helper, which acquires lock_sock(sk) an=
d
> spin_lock_bh(&sk->sk_lock.slock) and switches sk->sk_lock.dep_map to
> nvme_tcp_sk_key via lock_set_class(), preserving slock and updating the
> held lock class safely against BH activity. Add a small
> nvme_tcp_sk_class_idx() helper, shared name tables, and the matching
> CONFIG_DEBUG_LOCK_ALLOC=3Dn stub.
>
> The same nvme_tcp_sk_name string pointer is intentionally shared between
> nvme_tcp_tls_sk_key and nvme_tcp_sk_key. Process-context callers of
> lock_sock_nested() call mutex_acquire(&sk->sk_lock.dep_map, ...) before
> acquiring sk->sk_lock.slock, and lockdep_init_map_type() updates lock->na=
me
> and lock->key with separate stores. Sharing the name pointer prevents a
> concurrent caller from observing a mismatched name and key pair and
> triggering the class name mismatch warning in look_up_lock_class().
>
> Fixes: 447a7a3026ed ("nvme-tcp: delay nvme_tcp_reclassify_socket()")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+54be31318c91ba8d5cc3@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D54be31318c91ba8d5cc3
> Link: https://syzkaller.appspot.com/ai_job?id=3Dc19bfb55-0e55-4a7e-af70-8=
b777347507d
> To: "Jens Axboe" <axboe@kernel.dk>
> To: "Christoph Hellwig" <hch@lst.de>
> To: "Keith Busch" <kbusch@kernel.org>
> To: <linux-nvme@lists.infradead.org>
> To: "Sagi Grimberg" <sagi@grimberg.me>
> To: "Eric Dumazet" <edumazet@google.com>
>
> ---
> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 8a5040b3c..9e3d50e7b 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -223,34 +223,77 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue =
*queue);
>   * user-space socket API use.
>   */
>  static struct lock_class_key nvme_tcp_sk_key[2];
> +static struct lock_class_key nvme_tcp_tls_sk_key[2];
>  static struct lock_class_key nvme_tcp_slock_key[2];
>
> -static void nvme_tcp_reclassify_socket(struct socket *sock)
> -{
> -       struct sock *sk =3D sock->sk;
> +static const char * const nvme_tcp_sk_name[2] =3D {
> +       "sk_lock-AF_INET-NVME",
> +       "sk_lock-AF_INET6-NVME",
> +};
>
> -       if (WARN_ON_ONCE(!sock_allow_reclassification(sk)))
> -               return;
> +static const char * const nvme_tcp_slock_name[2] =3D {
> +       "slock-AF_INET-NVME",
> +       "slock-AF_INET6-NVME",
> +};
>
> +static int nvme_tcp_sk_class_idx(struct sock *sk)
> +{
>         switch (sk->sk_family) {
>         case AF_INET:
> -               sock_lock_init_class_and_name(sk, "slock-AF_INET-NVME",
> -                                             &nvme_tcp_slock_key[0],
> -                                             "sk_lock-AF_INET-NVME",
> -                                             &nvme_tcp_sk_key[0]);
> -               break;
> +               return 0;
>         case AF_INET6:
> -               sock_lock_init_class_and_name(sk, "slock-AF_INET6-NVME",
> -                                             &nvme_tcp_slock_key[1],
> -                                             "sk_lock-AF_INET6-NVME",
> -                                             &nvme_tcp_sk_key[1]);
> -               break;
> +               return 1;
>         default:
>                 WARN_ON_ONCE(1);
> +               return -1;
>         }
>  }
> +
> +static void nvme_tcp_reclassify_socket(struct socket *sock, bool tls)
> +{
> +       struct lock_class_key *sk_key;
> +       struct sock *sk =3D sock->sk;
> +       int idx;
> +
> +       if (WARN_ON_ONCE(!sock_allow_reclassification(sk)))
> +               return;
> +
> +       idx =3D nvme_tcp_sk_class_idx(sk);
> +       if (idx < 0)
> +               return;
> +
> +       /*
> +        * TLS queues use a separate sk_lock key during the handshake so =
that
> +        * GFP_KERNEL allocations made by tlshd under lock_sock() cannot =
form a
> +        * lockdep cycle with fs_reclaim -> q_usage_counter -> nvme_tcp_s=
k_key.
> +        * The slock class is safe to assign here while the socket is unh=
ashed.
> +        */
> +       sk_key =3D tls ? nvme_tcp_tls_sk_key : nvme_tcp_sk_key;
> +       sock_lock_init_class_and_name(sk, nvme_tcp_slock_name[idx],
> +                                     &nvme_tcp_slock_key[idx],
> +                                     nvme_tcp_sk_name[idx],
> +                                     &sk_key[idx]);
> +}
> +
> +static void nvme_tcp_reclassify_tls_sk_lock(struct socket *sock)
> +{
> +       struct sock *sk =3D sock->sk;
> +       int idx;
> +
> +       idx =3D nvme_tcp_sk_class_idx(sk);
> +       if (idx < 0)
> +               return;
> +
> +       lock_sock(sk);
> +       spin_lock_bh(&sk->sk_lock.slock);
> +       lock_set_class(&sk->sk_lock.dep_map, nvme_tcp_sk_name[idx],
> +                      &nvme_tcp_sk_key[idx], 0, _THIS_IP_);
> +       spin_unlock_bh(&sk->sk_lock.slock);
> +       release_sock(sk);
> +}
>  #else
> -static void nvme_tcp_reclassify_socket(struct socket *sock) { }
> +static void nvme_tcp_reclassify_socket(struct socket *sock, bool tls) { =
}
> +static void nvme_tcp_reclassify_tls_sk_lock(struct socket *sock) { }
>  #endif
>
>  static inline struct nvme_tcp_ctrl *to_tcp_ctrl(struct nvme_ctrl *ctrl)
> @@ -2137,6 +2180,7 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *n=
ctrl, int qid,
>  {
>         struct nvme_tcp_ctrl *ctrl =3D to_tcp_ctrl(nctrl);
>         struct nvme_tcp_queue *queue =3D &ctrl->queues[qid];
> +       bool tls =3D nvme_tcp_tls_configured(nctrl) && pskid;
>         int ret, rcv_pdu_size;
>         struct file *sock_file;
>
> @@ -2163,6 +2207,7 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *n=
ctrl, int qid,
>                 return PTR_ERR(sock_file);
>
>         sk_net_refcnt_upgrade(queue->sock->sk);
> +       nvme_tcp_reclassify_socket(queue->sock, tls);
>
>         /* Single syn retry */
>         tcp_sock_set_syncnt(queue->sock->sk, 1);
> @@ -2242,14 +2287,13 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl =
*nctrl, int qid,
>         }
>
>         /* If PSKs are configured try to start TLS */
> -       if (nvme_tcp_tls_configured(nctrl) && pskid) {
> +       if (tls) {
>                 ret =3D nvme_tcp_start_tls(nctrl, queue, pskid);
>                 if (ret)
>                         goto err_init_connect;
> +               nvme_tcp_reclassify_tls_sk_lock(queue->sock);
>         }
>
> -       nvme_tcp_reclassify_socket(queue->sock);
> -
>         ret =3D nvme_tcp_init_connection(queue);
>         if (ret)
>                 goto err_init_connect;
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
-upstream-moderation/618a1743-5d6d-4a32-8dd2-9906ac2f2b12%40mail.kernel.org=
.
