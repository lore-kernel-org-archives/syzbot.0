Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011440;
	b=vEerZ04NaBh97E70jfqw0yKEo+IGoFmeRSK/2d8m2kxq49Aypu0rqHezVN98Tdz+2wTO
	 pIYFQI07KLnnSFI0OlDLhKVcyWSZSAvRirLVQ5exKqec/WEatvkPoSF23geIibWknbAae
	 hSr5btNK3wfmdFalhGB4W6E1zwLwxQKjrsfQ6f+zX3S/+wmlfXodSwxAVXWruXRoN2FrY
	 C8HskCU37RhVxYgcv91dxmAODf3qvOeTiNwZPwvPAFSD1vv5FcwbVSDvnmGI0qP8cOrcL
	 l3/BksXRbqqa8ON1n4KEFr0uMeHiWH7FgqtZ9fDpehnRZatz91iIc3jRM+XcxGKhqAA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011440;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1N43CTQPG3jDMpWWLbaUpbmNY8GH3t6ivWUXGFl4L9A=;
	b=qmzHG3JLWwZsebDwD+gayhT2BI+aLhImSWtSunzebB5VBk7mwRiE655VjifOmKnX9Ykc
	 RHHvY8gl0ytz3442aiW9m8yKHyUzA1wszkhYIOGVou7JRnxRj30vZCAAHmtETG9luQg33
	 CzlIyAPbKjp28UxWdGlx0KNOVhrfSF6x7GNWXhQvqvcv/SWvw7QBxrkVZNx02zDBRzbvs
	 STt1nqm6hxeJar3gL/Bg39PJyY9WNit0X3I0qZy9fNzzPzHfruRB2GtJ2AqS6hLiQcRYI
	 8fcaToMnXTX4vY7rIaj64MIlB9ft9WpQmXM7fTTnDTNTytVWPjywXNtnSpx0a5yVwWg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="nAPe/85L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360AC606A682
	for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 17:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nAPe/85L
Received: by smtp.kernel.org (Postfix)
	id E5D9A1F01562; Fri, 11 Dec 2026 17:50:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797011439;
	b=BsvkeVcmq2mtL/b/uiRjfwlF6kjP7azIR/08DkTrsEvBuglKwXlld29sAJ2Z4jMv0yIi
	 XwCXRK0TFr7DQu+adB/RTzqmc9dRl6awtbnsqCIEVyU0V+784y4oNO1LO6+VcOucuIABD
	 1jsX2AegcyeJ9G0Nfu6tkfaDxaRyBzAKW+6l6i/FlVcNIFlu/ZdiR+2K7DCAp+LY9I/O1
	 DGeEHMylctJrAAWKQoQW01CE0dkyY2Dk4O0850ZIXKdsknevzERAEevBuA7T+CYYU/9bk
	 +EdyynEdOaV89NoRKn1a4jhl3Y7iGBVWC9O03LdKs3oZfiQnZcwCs66J2Y1aNu4q2xg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1N43CTQPG3jDMpWWLbaUpbmNY8GH3t6ivWUXGFl4L9A=;
	b=kklFkQNgVsfzAMtZlMc/nO4t6KmnR3jQhqgfeDmg4hl+uYpXwTizRrK6Hgw7vnR/4wBC
	 h1uboF9ZwpjqhxLoXp9/bufg3iqcOlUkPWME9XqPf3wFSAYPHKQ9Y3ce7rKD+ZE+lg+8E
	 HcKd44782/HxxWEey+Nu/2jVzvuAl/Y08MKC5hBNCzVUJngAxcIOKchpwf8RcybeCuEur
	 ejPNzl4EEql9UJsE1bsi1Jrit2MLHAwn4094hgYTH/o14rTNVXibkbtZfq7gG7K6bpVAM
	 zBsg3yGjT4VMIHZFm9uWWF+16uP6yBnalwtfYV7GVNWqhB5gyQO+GyKKm9O7RFZnFlg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="nAPe/85L";
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F22511F01563
	for <syzbot@kernel.org>; Fri, 11 Dec 2026 17:50:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nAPe/85L
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org F22511F01563
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=google.com
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71c451c1efeso893205eaf.1
        for <syzbot@kernel.org>; Fri, 11 Dec 2026 09:50:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011438; cv=none;
        d=google.com; s=arc-20260327;
        b=Ba23RS4RttqhH9D89vvF3Q1Yr8I2yK76vPjTQvCpBUYYReWpoOlMu5PgrcCpkrk5tc
         /Hrk4PZ22nJOS9+7HAdHF3BHL2x7ry9QA92CKx92wuv3GDwMO/W+xSV0PRe6TIvOZmhA
         SSESHeOibDFbCBbXI85nZGE0cXlI0EXcqDBUbfNXH/xC91vi0VtwP0M0TnviMNn4GnIz
         tQdvqu8fSaDPc/I/cISp0lwSxhq0YB1RDUq6gMCkennXjC5xLzc3SjrKD7XuxPNyOnI8
         coS+UVh4QDShQfiRFHm+j+vMRXz2MGYDrbEuCZzjNcJr2j75VEgII0ZZTQ2jW+ChAQCg
         fbHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1N43CTQPG3jDMpWWLbaUpbmNY8GH3t6ivWUXGFl4L9A=;
        fh=2Ld/g5BVZzBadtquf8mrXl84q+iOtbUed/2ECOFnmmI=;
        b=fdUUBAsQAbtPl9VRPJNpgrCLa4YjHaMFG+xDmzpGQAsDclCrjSc+Y3TZxGdHMG2PEM
         2FFYf8/GZQbGBkhuqM4RlcZ/JrYX4lKcEikNyQO+RSEr+WEjdPNJ6HwqA9D+m6BelyTK
         TeVXOUVUmk3m4PCcZlYonIt9Z2inx250upxd3ig6rK+E0BCdcjikNrfarvd02m1JnO0u
         CttHvlMwdHMy/y6DKZtZcB7aDDQrjPYtsOuMSR3YgN21fjHb58MuHJU7V/OnTKMuSSW7
         dSLT+B9Ae16xgNoPF14htUNLeNLh0ZgXzh4KotwqwnLJjzW7WfQFphOFShoIe5NQhp86
         umOQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797011438; x=1797616238; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1N43CTQPG3jDMpWWLbaUpbmNY8GH3t6ivWUXGFl4L9A=;
        b=nAPe/85LGfAiW7rJroL0sfRILvJkieBtC/ZC6GwQzYTWYyA8ZNwWPSIFHf0mk0l5Tx
         NeYTWGS+VCRK0E2QNswrl922VZ8Dx1pPGoHj6oeA4ShaU6ABAu158ykpyClkhY/xFwfx
         WOVu4zVy1k2nSgcpF19e0qTcKeDD1vDST01g1RwbsOKYOuT34hsyazhaq1VjvNXYW7fL
         xWDJ2rmYDoMovULdlSKweY49wSpU4I3l5uPQ3RclwsHgZom00+QzQv8Xp8HpUQXLHJcS
         FzyrIomL22qSa+kPs9FPliUOXFPeyyRX/jg9arUm+5QanBC3F1ZE/+W5acFHjTGx8oy8
         UhuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011438; x=1797616238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N43CTQPG3jDMpWWLbaUpbmNY8GH3t6ivWUXGFl4L9A=;
        b=ZRKKQp5UTXcPCtlg65sdyLBnga3SM5MPHeuEopwlzxRzZR4wtJv0Gyevo9/tc5QlsB
         BtwbIcsl66LSRyl7uJMYL7mgMh1tJYCXzJr8ox9to80Xds7BSM4RqZ6s2LPPVNFNLgc7
         M+r6BDFYn++6iaHzGFKiHeV6AOLSYgiz/1w708oOwL/61mBfjop2noP0XNwdh1+E1Zhd
         16gZ+DE0+zpfzsUn+Zq1IuZ2pcArDDkcIDPH8fEWpaDLYMRUZnTN8oVdy4HFobXLFvg2
         u4mVDVEmls89XieW2sHnG0GjbYWFB/FvQnU+pWq5ee7REIi8DWo2z5FqzFDLA6dbeFRJ
         DfZg==
X-Gm-Message-State: APuU4Z93lmJk+D5PQ+xX1MB0U7RTUgT+FKY5DndmB9R4gkfPFrk5gktv
	kCfMLn1jvOkktkIuK2ZxmwXQ95Dp+SonCRjsNkn+ltTbn/yxv1tXUEUzBz9mktI1CsX7KdBW67j
	nO0oyuKw8E4IvHVJ1lKwqfmQRLYfFnQ9OtjY4vMVVC8ZLT4CEvEh6RdO9
X-Gm-Gg: AZFdTZdBwyuAu4psRNoAF7Ekra/Q4d4C7PC/7zuTuYqZiqJvtjd6+WXav5Otp6CS+LP
	AB/6/ObO/okukmJBhQT/eSpEE//MGOHe9+VZFnod2EoFE+oS0FsHuKRSVA3GYB5KJEz0TIVzsbU
	SfL4vR5me1afwzlEYrsBbz4BB0Ba4CyZ+gWwkHBHAaG/f5fhFNTYooqplKUryewsr6SjEfI4aCz
	T1t4ruERf1G8rg3q+ckQq2X+JFoywLUNU3JWKCKGytra3Gr93DiycnWDzVJD3jH3gFHWhtBYl6a
	8sTIU3K5BFnBOTW9YO2sZM2IeyzSVPlUcCLmEHiXVAuvp0ym7wddQWMrt4MwJw9JZ5KYhJinafx
	4PEEH5sutsfrAIh4GJYfXp6jD6njeffNTWbFt+nWr4Nd/auPvHbr/ESYsUIXVRl4p+n+mqpD7a/
	3WXIG4Nn1b6w8nqZdLhpb363T97CNx2UfKAR4N0o4qXoqQN/KPJaFcQognDKXgFe39X2UeI7in9
	7d25R95nPMUbZQVqpdeA3AlElIZWw==
X-Received: by 2002:a4a:d082:0:b0:71b:82fc:ad97 with SMTP id
 006d021491bc7-71c56fe6508mr690331eaf.54.1797011437298; Fri, 11 Dec 2026
 09:50:37 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <d92935b7-56aa-42ba-8cbd-c7dbae653474@mail.kernel.org>
In-Reply-To: <d92935b7-56aa-42ba-8cbd-c7dbae653474@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Fri, 11 Dec 2026 18:50:24 +0100
X-Gm-Features: Aa3M54opylwoVepS0nr5q0Gs97twkdoIVLLDr5pdbQ9l35IgLLdjQ6CSyav3Row
Message-ID: <CANp29Y4BaVuS7dOmVjx9NG+D1sxRN2K+UNU3_R9SeJFmQ8tcDQ@mail.gmail.com>
Subject: Re: [PATCH RFC] ppp: serialize channel connect, disconnect, and unregister
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Fri, Dec 11, 2026 at 6:36=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> Commit 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan=
")
> and commit febe8012458f ("ppp: remove pch->chan NULL checks from tx path"=
)
> rely on the invariant that every channel on ppp->channels has a non-NULL
> pch->chan. However, PPPIOCCONNECT and PPPIOCDISCONN in ppp_ioctl() only
> serialize with each other via ppp_mutex, while channel drivers invoke
> ppp_unregister_channel() without ppp_mutex. Because
> ppp_unregister_channel() called ppp_disconnect_channel() before acquiring
> pch->chan_sem and pch->downl to clear pch->chan, a concurrent
> ppp_connect_channel() could see pch->ppp =3D=3D NULL and pch->chan !=3D N=
ULL
> while unregistration was in progress (during synchronize_net(), between
> clearing pch->ppp and unlinking pch->clist, or after ppp_connect_channel(=
)
> dropped pch->downl before adding pch->clist) and attach the channel to
> ppp->channels just before pch->chan became NULL. Concurrent PPPIOCDISCONN
> and ppp_unregister_channel() could also allow unregistration to skip
> waiting for list_del_rcu() and synchronize_net(). Subsequent transmit or
> forwarding paths such as ppp_push(), ppp_mp_explode(), and
> ppp_fill_forward_path() then dereference a NULL pch->chan, causing a kern=
el
> oops (KASAN: null-ptr-deref in ppp_push).
>
> Serialize channel connection, disconnection, and unregistration using the
> per-channel mutex pch->chan_sem. Factor out __ppp_disconnect_channel()
> requiring pch->chan_sem to be held, acquire pch->chan_sem in
> ppp_disconnect_channel(), and hold pch->chan_sem continuously across both
> __ppp_disconnect_channel() and setting pch->chan =3D NULL in
> ppp_unregister_channel(). In ppp_connect_channel(), acquire pch->chan_sem
> inside pn->all_ppp_mutex around the pch->upl critical section, check
> !pch->chan before taking ppp_lock(ppp), and remove the inner pch->downl
> lock/unlock since pch->chan cannot be cleared while pch->chan_sem is held=
.
>
> Using pch->chan_sem avoids acquiring ppp_mutex in ppp_unregister_channel(=
),
> which would cause an AB-BA deadlock with rtnl_lock in PPPoX teardown path=
s,
> and preserves the lock ordering channel.chan_sem -> channel.upl ->
> ppp.wlock -> ppp.rlock -> channel.downl. Keeping pch->downl around settin=
g
> pch->chan =3D NULL in ppp_unregister_channel() maintains synchronization =
with
> BH/softirq readers that do not take pch->chan_sem.
>
> Fixes: 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan=
")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+3b775de8f788645b9a61@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D3b775de8f788645b9a61
> Link: https://syzkaller.appspot.com/ai_job?id=3D6543247a-7eff-458b-887c-4=
00f72c9aff6
> To: "Andrew Lunn" <andrew+netdev@lunn.ch>
> To: "David S. Miller" <davem@davemloft.net>
> To: "Eric Dumazet" <edumazet@kernel.org>
> To: "Jakub Kicinski" <kuba@kernel.org>
> To: <linux-ppp@vger.kernel.org>
> To: <netdev@vger.kernel.org>
> To: "Paolo Abeni" <pabeni@redhat.com>
> To: "Qingfang Deng" <dqfext@gmail.com>
> Cc: "Qingfang Deng" <qingfang.deng@linux.dev>
>
> ---
> diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.=
c
> index 29847dc4b..09d428cc3 100644
> --- a/drivers/net/ppp/ppp_generic.c
> +++ b/drivers/net/ppp/ppp_generic.c
> @@ -175,7 +175,7 @@ struct channel {
>         struct ppp_file file;           /* stuff for read/write/poll */
>         struct list_head list;          /* link in all/new_channels list =
*/
>         struct ppp_channel *chan;       /* public channel data structure =
*/
> -       struct mutex chan_sem;          /* protects `chan' during chan io=
ctl */
> +       struct mutex chan_sem;          /* protects `chan' and serializes=
 connect/disconnect */
>         spinlock_t      downl;          /* protects `chan', file.xq deque=
ue */
>         struct ppp __rcu *ppp;          /* ppp unit we're connected to */
>         struct net      *chan_net;      /* the net channel belongs to */
> @@ -203,8 +203,8 @@ struct ppp_config {
>   * Both the ppp.rlock and ppp.wlock locks protect the ppp.channels
>   * list and the ppp.n_channels field, you need to take both locks
>   * before you modify them.
> - * The lock ordering is: channel.upl -> ppp.wlock -> ppp.rlock ->
> - * channel.downl.
> + * The lock ordering is: channel.chan_sem -> channel.upl -> ppp.wlock ->
> + * ppp.rlock -> channel.downl.
>   */
>
>  static DEFINE_MUTEX(ppp_mutex);
> @@ -290,6 +290,7 @@ static void ppp_release_interface(struct ppp *ppp);
>  static struct ppp *ppp_find_unit(struct ppp_net *pn, int unit);
>  static struct channel *ppp_find_channel(struct ppp_net *pn, int unit);
>  static int ppp_connect_channel(struct channel *pch, int unit);
> +static int __ppp_disconnect_channel(struct channel *pch);
>  static int ppp_disconnect_channel(struct channel *pch);
>  static void ppp_release_channel(struct channel *pch);
>  static int unit_get(struct idr *p, void *ptr, int min);
> @@ -3093,11 +3094,12 @@ ppp_unregister_channel(struct ppp_channel *chan)
>         chan->ppp =3D NULL;
>
>         /*
> -        * This ensures that we have returned from any calls into
> -        * the channel's start_xmit or ioctl routine before we proceed.
> +        * Hold chan_sem across disconnect and clearing pch->chan so the
> +        * channel cannot be reconnected while unregistering and any acti=
ve
> +        * start_xmit or channel ioctl call has finished before we procee=
d.
>          */
> -       ppp_disconnect_channel(pch);
>         mutex_lock(&pch->chan_sem);
> +       __ppp_disconnect_channel(pch);
>         spin_lock_bh(&pch->downl);
>         pch->chan =3D NULL;
>         spin_unlock_bh(&pch->downl);
> @@ -3602,26 +3604,25 @@ ppp_connect_channel(struct channel *pch, int unit=
)
>         if (!ppp)
>                 goto out;
>         dev =3D netdev_from_priv(ppp);
> +
> +       mutex_lock(&pch->chan_sem);
>         spin_lock(&pch->upl);
>         ret =3D -EINVAL;
>         if (rcu_dereference_protected(pch->ppp, lockdep_is_held(&pch->upl=
)) ||
>             rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->=
upl)))
>                 goto outl;
>
> -       ppp_lock(ppp);
> -       spin_lock_bh(&pch->downl);
>         if (!pch->chan) {
>                 /* Don't connect unregistered channels */
> -               spin_unlock_bh(&pch->downl);
> -               ppp_unlock(ppp);
>                 ret =3D -ENOTCONN;
>                 goto outl;
>         }
> +
> +       ppp_lock(ppp);
>         if (pch->chan->direct_xmit)
>                 dev->priv_flags |=3D IFF_NO_QUEUE;
>         else
>                 dev->priv_flags &=3D ~IFF_NO_QUEUE;
> -       spin_unlock_bh(&pch->downl);
>         if (pch->file.hdrlen > ppp->file.hdrlen)
>                 ppp->file.hdrlen =3D pch->file.hdrlen;
>         hdrlen =3D pch->file.hdrlen + 2;  /* for protocol bytes */
> @@ -3636,6 +3637,7 @@ ppp_connect_channel(struct channel *pch, int unit)
>
>   outl:
>         spin_unlock(&pch->upl);
> +       mutex_unlock(&pch->chan_sem);
>   out:
>         mutex_unlock(&pn->all_ppp_mutex);
>         return ret;
> @@ -3645,11 +3647,13 @@ ppp_connect_channel(struct channel *pch, int unit=
)
>   * Disconnect a channel from its ppp unit.
>   */
>  static int
> -ppp_disconnect_channel(struct channel *pch)
> +__ppp_disconnect_channel(struct channel *pch)
>  {
>         struct ppp *ppp;
>         int err =3D -EINVAL;
>
> +       lockdep_assert_held(&pch->chan_sem);
> +
>         spin_lock(&pch->upl);
>         ppp =3D rcu_replace_pointer(pch->ppp, NULL, lockdep_is_held(&pch-=
>upl));
>         spin_unlock(&pch->upl);
> @@ -3667,6 +3671,17 @@ ppp_disconnect_channel(struct channel *pch)
>         return err;
>  }
>
> +static int
> +ppp_disconnect_channel(struct channel *pch)
> +{
> +       int err;
> +
> +       mutex_lock(&pch->chan_sem);
> +       err =3D __ppp_disconnect_channel(pch);
> +       mutex_unlock(&pch->chan_sem);
> +       return err;
> +}
> +
>  /* Purge after the grace period: a late ppp_input() may still queue an
>   * skb on pch->file.rq before the last RCU reader drains.
>   */
>
>
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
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
-upstream-moderation/d92935b7-56aa-42ba-8cbd-c7dbae653474%40mail.kernel.org=
.
