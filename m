Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894082;
	b=F+pBf66zFSYkjo7wGHS51aP5Gh53Wm1uBDxaIaRVWLt2EQdjmR97ZjdrTedVj4zFLN0M
	 blw3jfCJymNwNYejb8CxV09vDq+orYHXbpaxlfRENCL0Y9fi6QI2tuQUtIR4mXUhhXmC+
	 pKIYwuqCv3wSm3GK73uH3yY3hZfTJnB+RUXpL79kiCwhfv1z0jqUu1clXuNyLOs5e8JW2
	 V9rsa8HAzubkP7Hf8ocCDjvlSY+oRFCO+UGV0fHUHQlH9IEvZMnsbJEBEIJbRzGW66Xso
	 nVmkOIsvJVGXyOuJXQlzX7AvYjWWnIEMjgx93FrjOD95AnOQ6upl3n2BKbatvJi8kLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ETxI4/h9B3AAsysasA9mmNWlKsRYCFL32Ykjc898Gv4=;
	b=fgsZxSqfsyIK0EL0KkucBW7Y2bM7XKFoKyAY+YMrtPgAPKQ0O7Y900fXPL+Yzwi2WO/L
	 2pxoKuNxwaRqb/RxFkg1l9TgvVrDETE5Ph53C9Y8k+t7znP9cb7JqM0qDgeCEOcQgIkyO
	 ytltc/C+k0egzKg6v4qgyKv5DVxC8rrVAKQ1beE2iPdQlEKvSiJ2QGKPFFN+ogScVwiGr
	 ulGS0EWB94HEFAC1LeQsflGmWgELa8OgmDn8y2wHWaygVLYD/lr7iBBembA2LMbfq7zpe
	 lY278j1Cn7rJjmC7SMRX+0Um+s7ViAS7UE4Mwvim9wHJxTlk3vUNk/r6gMK812VXdGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4Sjd63C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE799606A333
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 23:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE799606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4Sjd63C
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866744e30b7so144558a34.1
        for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 15:01:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797894080; cv=none;
        d=google.com; s=arc-20260327;
        b=eBP/INytIrWITzueJ1tLVf7JRMrPJPRhApRVsOUx3wYsyRZnrksobx9WscH3Lgn533
         CrUH+WpJFuGKBkobtOw1t665xkNkomdeTf52FqJxCCBy1Q54iB57CaJoPbHuRzVJ9q4s
         4oexqMSQjWvAIpqXwJzVH8JNW8sPiajWCZuRbojPqrQuNFvLZyaQs0+sA9qdDnQ4xCi/
         QNJZasyfJbBdVUSuvRPLkjXtJfb3aPiAuzK16gC3kgebJgbNsf1mMiKMnZ8vu1dfj2bP
         su1/wN7C2jZ2zcTdqmiPpt9ufEVODrQGQfFSdVJrp6qv9xgTEZbZyqUh56ZFTIibjAn3
         v2pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ETxI4/h9B3AAsysasA9mmNWlKsRYCFL32Ykjc898Gv4=;
        fh=8/vQcAg/z9Smj9uEjfb5Z4BIiE+t37hwVIhw9qlg6G8=;
        b=j6IW1/+p+k4H4mTgjWgSQ0DPk1JBqsSvllLAcQ1LoeEFq0pI7wX4qkWQ8lmxLLCmdN
         HNSVbZSlNKpr4Vchyghi+Rbyx9S1WerzNHTR/sSpWS4of5HHIh0EqWNLgK8tiRuZlyvq
         ZcDdkoneNL42GYcHHefbnZTRnzNZKJOMh48t0QVcZflWunP4+hOFw3HPm7O+hC5JJdrH
         kN77Hn0sp0BrYsGCcGNF5R2FOrdTX01gqyxht7tSpoowNwFz7Rm4dm1Nb84JmYx9xbSa
         Wx8njUCU7jajLMtMeGq/3oeVazbfLypb16F811wWdlYb8a1xjD0XIAP+kwf8l/TetEov
         eYNQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797894080; x=1798498880; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ETxI4/h9B3AAsysasA9mmNWlKsRYCFL32Ykjc898Gv4=;
        b=f4Sjd63Caq+QFfVJpDY27QIE0MWIGbUDRxADP1W/8EIErSzn6N+GgLiOUrWq9gvi1E
         pNsf0x3qUT9/U69NVALTU7R0twr8k7Ir9XzItz525o4vssbFnJdP7/EQQUL7cJthx/YP
         6jmh4sMj4k/u78rylf4MvoUk2ZfoUrnO8BiCqNI1sfFzlHGhCN0hyKh8KRbJVoUW8jfl
         4svz91J8o7I8pBU2FnQFVpiUFN2P+pMdVdkXyJ82a7bvr0ndZcMsP42bUxcxp6PSAHcA
         pHI0CTm62HZMPALpkSgJXhkmlkltkkvAc7lT43dLyr36q3o8pzjC8w3QO/vcEHL4Y2x4
         uKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894080; x=1798498880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETxI4/h9B3AAsysasA9mmNWlKsRYCFL32Ykjc898Gv4=;
        b=mNRu+XSi5EKfTZtBob+ijdNBCHsUm6PA16aqU94E34B7/aet4InsYEUezTTtVQF+mn
         oF3bdbqyoQP9BtlYRM+/sdYcJ/WBsXYDgFyiod2UzUm0tu3TGjmSSWhgOHbN/eXzt+FT
         X7igz7EJrt//w93OzB6tqwdJALChCBwcCoNIL0BHNWr8cPYiVYxNrgkB21WNOHdLxxyR
         Bv77jw9bzhVAZ4ioLDDl5E2+uypQsGZ/AQmUwVo2p2AhghkvAyjgHB9ShgytenMh/ZWk
         MJOj6fcbF8ErhY3vczdCRXA+Q0wWWWENmdi8Xt8s8VrsFtHvzTlRpXdA/c0IIiJLKO0d
         TtVw==
X-Forwarded-Encrypted: i=1; AL+hErH9eAtOOY+yOx9FpkIoG0mZBPUGsBrvmYTpkWmz73gbBpAvLnDI9zIGnPcj7ekQnfwr0v2rruc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEJMNFyaPV0IAIFzs/OqrCMl8QcMoeSbxre/5bYipRecXH07qlU
	hr17JOE8f16G600Cj7mBwFQIS88L9rIcyOekl/95+5mE0i0MHjCXLppVY88dhaeJbE+n3++drLv
	cEv50V4AHoiwXTXaMn3MnDbELhhNMrbc5u5Nicoq5
X-Gm-Gg: AZFdTZf7xn41zpU98yeyh7ZflSGIR9NP9wm0O21LBxEhbcxH/W4r0u7aG6UzJBwOccx
	gvx/3NUxRgQ44e2XJqupYfnJmupV3KzBqsB6vfxatm1r8v3QOqFXe4uYyEh83WjZ+Q3O+9JhBie
	MAWij8K6T3ksms+0p9E6x+0yf8aipMxg5ZApFLyoQfTrxSmmsC3QJWWZazn/WlB0I5dB2aF3EB3
	thoMD7mHRFs4mt2akw5wzut5uo19N/O+vwCSxiAtSLvt8Ei/2bon67aRHfka6FFbNIh4gWkAcOl
	F941CM0rrvQplBj+50W0ilSvs5JBaF4KJN3PU+DDxG46g94B7i9Dggg4fPEHO26xXpr0OYYsu7H
	pxM24L+bXpVYlmae39W9ENrcJdWI4PN+MEVEAQbFPHOf+4dwq9dLzuny8nca0OJBw0GSbsDsFcu
	pNSkhzlVvouOOcqNaixQLqKNqn9zlsVrb6ZLn6Fwv9lBiY6CJgJ+f7wsCCeNXoer6JFNJOpbA=
X-Received: by 2002:a05:6830:905:b0:866:5bcf:256a with SMTP id
 46e09a7af769-8665bcf2882mr4665010a34.28.1797894079972; Mon, 21 Dec 2026
 15:01:19 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <b26918fa-7319-44e0-b776-82f5e259611c@mail.kernel.org>
In-Reply-To: <b26918fa-7319-44e0-b776-82f5e259611c@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 22 Dec 2026 00:01:08 +0100
X-Gm-Features: Aa3M54osjgu-LMjAaUqtc4i2mZgCFODjEeh_W5VkOClHlEZWfVe8wou0RTDrDco
Message-ID: <CANp29Y6Utgx2U1=0Tw-tMK40OUJ+Va=CTiWBZCSOvv1QkNxMfA@mail.gmail.com>
Subject: Re: [PATCH RFC] mm/mglru: serialize capability updates in enabled_store()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Mon, Dec 21, 2026 at 9:50=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> Concurrent writes to /sys/kernel/mm/lru_gen/enabled through separate open
> file descriptors can run enabled_store() simultaneously because
> kernfs_fop_write_iter() only serializes writes per open file via of->mute=
x.
> In enabled_store(), only updates to lru_gen_caps[LRU_GEN_CORE] are
> protected by state_mutex inside lru_gen_change_state(), while
> lru_gen_caps[LRU_GEN_MM_WALK] and lru_gen_caps[LRU_GEN_NONLEAF_YOUNG] are
> toggled with static_branch_enable() and static_branch_disable() without a=
ny
> common lock. Both static_key_enable() and static_key_disable() only acqui=
re
> cpus_read_lock(), so an enable and a disable call on the same key can rac=
e.
> While static_key_enable_cpuslocked() holds jump_label_lock() and runs
> jump_label_update(), it temporarily sets key->enabled to -1; a concurrent
> static_key_disable_cpuslocked() reads that -1 before taking
> jump_label_lock(), triggers the WARNING at kernel/jump_label.c:234
> ("atomic_read(&key->enabled) !=3D 0"), and returns early without disablin=
g
> the key. Concurrent writers can also interleave across the loop and leave
> lru_gen_caps[] in a state matching neither write.
>
> Move state_mutex out of lru_gen_change_state() to file scope as
> lru_gen_state_mutex, include linux/cleanup.h, and hold
> guard(mutex)(&lru_gen_state_mutex) in enabled_store() after input parsing
> across the entire NR_LRU_GEN_CAPS loop. In lru_gen_change_state(), replac=
e
> the inner lock and unlock calls with
> lockdep_assert_held(&lru_gen_state_mutex), and move the enabled =3D=3D
> lru_gen_enabled() early return ahead of cgroup_lock(), cpus_read_lock(),
> and get_online_mems() so those locks are skipped when LRU_GEN_CORE is
> unchanged.
>
> Removing the inner lock from lru_gen_change_state() ensures
> lru_gen_state_mutex always nests outside cgroup_lock(), cpus_read_lock(),
> and get_online_mems(), avoiding a lock-ordering inversion with the static
> branch helpers that acquire cpus_read_lock() and jump_label_lock().
> enabled_store() is the only caller of lru_gen_change_state(), and no othe=
r
> code modifies lru_gen_caps[].
>
> Fixes: 354ed5974429 ("mm: multi-gen LRU: kill switch")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+01c0f0a7b806c3afd3c2@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D01c0f0a7b806c3afd3c2
> Link: https://syzkaller.appspot.com/ai_job?id=3D25412355-e61d-429f-8f51-8=
754aec100a9
> To: "Andrew Morton" <akpm@linux-foundation.org>
> To: "Johannes Weiner" <hannes@cmpxchg.org>
> To: "Kairui Song" <kasong@tencent.com>
> To: <linux-mm@kvack.org>
> To: "Yu Zhao" <yuzhao@google.com>
> Cc: "Axel Rasmussen" <axelrasmussen@google.com>
> Cc: "Barry Song" <baohua@kernel.org>
> Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>
> Cc: "Baoquan He" <baoquan.he@linux.dev>
> Cc: "Michal Hocko" <mhocko@kernel.org>
> Cc: "Qi Zheng" <qi.zheng@linux.dev>
> Cc: "Shakeel Butt" <shakeel.butt@linux.dev>
> Cc: "Wei Xu" <weixugc@google.com>
> Cc: "Yuanchu Xie" <yuanchu@google.com>
>
> ---
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30..ca2860ccb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -59,6 +59,7 @@
>  #include <linux/mmu_notifier.h>
>  #include <linux/parser.h>
>  #include <linux/swap_ops.h>
> +#include <linux/cleanup.h>
>
>  #include <asm/tlbflush.h>
>  #include <asm/div64.h>
> @@ -5577,19 +5578,20 @@ static bool drain_evictable(struct lruvec *lruvec=
)
>         return true;
>  }
>
> +static DEFINE_MUTEX(lru_gen_state_mutex);
> +
>  static void lru_gen_change_state(bool enabled)
>  {
> -       static DEFINE_MUTEX(state_mutex);
> -
>         struct mem_cgroup *memcg;
>
> +       lockdep_assert_held(&lru_gen_state_mutex);
> +
> +       if (enabled =3D=3D lru_gen_enabled())
> +               return;
> +
>         cgroup_lock();
>         cpus_read_lock();
>         get_online_mems();
> -       mutex_lock(&state_mutex);
> -
> -       if (enabled =3D=3D lru_gen_enabled())
> -               goto unlock;
>
>         static_branch_enable_cpuslocked(&lru_switch);
>
> @@ -5626,8 +5628,6 @@ static void lru_gen_change_state(bool enabled)
>
>         static_branch_disable_cpuslocked(&lru_switch);
>
> -unlock:
> -       mutex_unlock(&state_mutex);
>         put_online_mems();
>         cpus_read_unlock();
>         cgroup_unlock();
> @@ -5688,6 +5688,8 @@ static ssize_t enabled_store(struct kobject *kobj, =
struct kobj_attribute *attr,
>         else if (kstrtouint(buf, 0, &caps))
>                 return -EINVAL;
>
> +       guard(mutex)(&lru_gen_state_mutex);
> +
>         for (i =3D 0; i < NR_LRU_GEN_CAPS; i++) {
>                 bool enabled =3D caps & BIT(i);
>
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
-upstream-moderation/b26918fa-7319-44e0-b776-82f5e259611c%40mail.kernel.org=
.
